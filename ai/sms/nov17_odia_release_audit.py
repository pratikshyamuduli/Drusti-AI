
"""Drusti AI — November 17 Odia Release Audit.

Owner: Shakti
Branch: ai-sh

Rechecks the November 16 synthetic holdout examples.
Adds limited input and mixed-language probes.

This is NOT a new independent test dataset.
Never infer real-world fraud accuracy from this audit.
"""

import csv
from collections import Counter
from pathlib import Path

from ai.sms.odia_rules import analyze_odia


ROOT = Path(__file__).resolve().parents[2]

INPUT = (
    ROOT
    / "docs"
    / "shakti"
    / "nov16_odia_holdout_cases.csv"
)

OUTPUT = (
    ROOT
    / "docs"
    / "shakti"
    / "nov17_odia_audit_results.csv"
)

FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}

ALLOWED_RISKS = {
    "low",
    "medium",
    "high",
    "unable_to_assess",
}


def read_cases():
    with INPUT.open(
        "r", encoding="utf-8-sig", newline=""
    ) as handle:
        rows = list(csv.DictReader(handle))

    required = {
        "id",
        "channel",
        "text",
        "label",
        "template_group",
    }

    if not rows:
        raise ValueError("No evaluation cases found.")

    if not required.issubset(rows[0]):
        raise ValueError("Missing required CSV columns.")

    if len(rows) != 24:
        raise ValueError(
            f"Expected 24 cases, received {len(rows)}"
        )

    ids = [row["id"] for row in rows]

    if len(ids) != len(set(ids)):
        raise ValueError("Duplicate case IDs found.")

    return rows


def validate_result(result):
    if set(result) != FIELDS:
        raise ValueError(
            f"Incorrect response fields: {set(result)}"
        )

    if result["risk_level"] not in ALLOWED_RISKS:
        raise ValueError("Unexpected risk level.")

    for field in ("signals", "reasons", "safe_actions"):
        if not isinstance(result[field], list):
            raise ValueError(f"{field} must be a list.")

    if not isinstance(result["limitations"], str):
        raise ValueError("limitations must be text.")

    if not result["limitations"]:
        raise ValueError("Missing limitations.")

    if result["signals"] and not result["reasons"]:
        raise ValueError(
            "Warning signals must have reasons."
        )


def make_record(
    case_id,
    category,
    label,
    source,
    text,
    note,
):
    result = analyze_odia(text, source=source)
    validate_result(result)

    return {
        "case_id": case_id,
        "category": category,
        "expected_label": label,
        "source": source,
        "risk_level": result["risk_level"],
        "signals": ";".join(result["signals"]),
        "reasons": ";".join(result["reasons"]),
        "safe_actions": ";".join(
            result["safe_actions"]
        ),
        "limitations": result["limitations"],
        "note": note,
    }


def main():
    cases = read_cases()
    records = []
    lookup = {row["id"]: row for row in cases}

    tp = fp = tn = fn = 0
    outcomes = Counter()

    # Recheck all previously evaluated synthetic cases.
    for row in cases:
        record = make_record(
            case_id=row["id"],
            category="repeated_synthetic_holdout",
            label=row["label"],
            source=row["channel"],
            text=row["text"],
            note="Previously evaluated on Nov 16.",
        )

        alert = record["risk_level"] == "high"
        label = row["label"]

        if label == "suspected_scam":
            if alert:
                tp += 1
            else:
                fn += 1
        elif label == "ordinary":
            if alert:
                fp += 1
            else:
                tn += 1
        elif label != "ambiguous":
            raise ValueError(
                f"Unexpected case label: {label}"
            )

        records.append(record)
        outcomes[record["risk_level"]] += 1

    # Additional diagnostic probes.
    # No expected fraud label is assigned to these.
    probes = [
        (
            "P001",
            "empty",
            "sms",
            "",
            "Empty input must remain uncertain.",
        ),
        (
            "P002",
            "english_only",
            "sms",
            "Never share your OTP with anyone.",
            "English-only text outside Odia module scope.",
        ),
        (
            "P003",
            "mixed_suspicious",
            lookup["H001"]["channel"],
            lookup["H001"]["text"]
            + " Please verify independently.",
            "Odia suspicious sample with English addition.",
        ),
        (
            "P004",
            "mixed_ordinary",
            lookup["H009"]["channel"],
            lookup["H009"]["text"]
            + " Stay safe.",
            "Odia ordinary sample with English addition.",
        ),
        (
            "P005",
            "ambiguous",
            lookup["H017"]["channel"],
            lookup["H017"]["text"],
            "Repeat an ambiguous example.",
        ),
        (
            "P006",
            "email_reuse",
            "email",
            lookup["H001"]["text"],
            "Recheck same Odia text through email pathway.",
        ),
    ]

    for case_id, category, source, text, note in probes:
        records.append(
            make_record(
                case_id=case_id,
                category=category,
                label="not_scored",
                source=source,
                text=text,
                note=note,
            )
        )

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)

    with OUTPUT.open(
        "w", encoding="utf-8", newline=""
    ) as handle:
        writer = csv.DictWriter(
            handle,
            fieldnames=list(records[0]),
        )
        writer.writeheader()
        writer.writerows(records)

    print("NOVEMBER 17 ODIA RELEASE AUDIT")
    print("Repeated Nov 16 cases:", len(cases))
    print("Additional diagnostic probes:", len(probes))
    print("Total rows:", len(records))
    print()

    print("REPEATED HOLDOUT BINARY COUNTS")
    print("TP:", tp)
    print("FP:", fp)
    print("TN (ordinary, no high alert):", tn)
    print("FN:", fn)
    print("Observed risks:", dict(outcomes))
    print()

    print("CASE RESULTS")

    for record in records:
        print(
            record["case_id"],
            record["category"],
            "risk=" + record["risk_level"],
            "signals=" + record["signals"],
        )

    print()
    print("Saved:", OUTPUT)
    print(
        "CAUTION: Repeated synthetic results do not "
        "constitute independent validation."
    )


if __name__ == "__main__":
    main()
