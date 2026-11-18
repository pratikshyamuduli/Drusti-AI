
"""November 16 synthetic Odia risk evaluation.

No model retraining.
No real personal data.
Do not interpret these results as real-world fraud accuracy.
"""

import csv
from collections import Counter
from pathlib import Path

from ai.sms.odia_rules import analyze_odia


OLD_DATA = Path(
    "docs/shakti/nov15_odia_synthetic_cases.csv"
)

TEST_DATA = Path(
    "docs/shakti/nov16_odia_holdout_cases.csv"
)

OUTPUT = Path(
    "docs/shakti/nov16_odia_qa_results.csv"
)


def read_rows(path):
    with path.open(encoding="utf-8-sig", newline="") as file:
        return list(csv.DictReader(file))


def main():
    old_rows = read_rows(OLD_DATA)
    test_rows = read_rows(TEST_DATA)

    assert len(test_rows) == 24
    assert len({r["id"] for r in test_rows}) == 24

    old_groups = {
        row["template_group"] for row in old_rows
    }

    new_groups = {
        row["template_group"] for row in test_rows
    }

    overlap = old_groups & new_groups

    if overlap:
        raise ValueError(
            f"Overlapping template groups: {sorted(overlap)}"
        )

    old_texts = {row["text"].strip() for row in old_rows}

    if any(
        row["text"].strip() in old_texts
        for row in test_rows
    ):
        raise ValueError(
            "Exact text reuse found between development and test sets."
        )

    tp = fp = tn = fn = unsupported = 0
    output_rows = []
    observed = Counter()

    for row in test_rows:
        expected = row["label"]

        result = analyze_odia(
            row["text"],
            source=row["channel"],
        )

        risk = result["risk_level"]
        predicted_alert = risk == "high"

        observed[risk] += 1

        if risk == "unable_to_assess":
            unsupported += 1

        if expected == "suspected_scam":
            if predicted_alert:
                outcome = "TP"
                tp += 1
            else:
                outcome = "FN"
                fn += 1

        elif expected == "ordinary":
            if predicted_alert:
                outcome = "FP"
                fp += 1
            else:
                outcome = "TN_no_high_alert"
                tn += 1

        elif expected == "ambiguous":
            outcome = "AMBIGUOUS_NOT_SCORED"

        else:
            raise ValueError(
                f"Unexpected label: {expected}"
            )

        output_rows.append({
            "id": row["id"],
            "channel": row["channel"],
            "expected_label": expected,
            "observed_risk": risk,
            "signals": ";".join(result["signals"]),
            "reasons": ";".join(result["reasons"]),
            "safe_actions": ";".join(
                result["safe_actions"]
            ),
            "outcome": outcome,
            "template_group": row["template_group"],
            "review_status": row["review_status"],
        })

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)

    with OUTPUT.open(
        "w", encoding="utf-8", newline=""
    ) as file:
        writer = csv.DictWriter(
            file, fieldnames=list(output_rows[0].keys())
        )
        writer.writeheader()
        writer.writerows(output_rows)

    print("NOVEMBER 16 ODIA SYNTHETIC EVALUATION")
    print("Development cases:", len(old_rows))
    print("Test cases:", len(test_rows))
    print("Template group overlap:", len(overlap))
    print("Actual output counts:", dict(observed))
    print()
    print("BINARY HIGH-ALERT COUNTS")
    print("TP:", tp)
    print("FP:", fp)
    print("TN (ordinary, no high alert):", tn)
    print("FN:", fn)
    print("Unable to assess (all labels):", unsupported)
    print()

    print("CASE-BY-CASE RESULTS")

    for row in output_rows:
        print(
            row["id"],
            "expected=", row["expected_label"],
            "observed=", row["observed_risk"],
            "outcome=", row["outcome"],
            "signals=", row["signals"],
        )

    print()
    print("Saved:", OUTPUT)
    print(
        "Caution: Binary no-alert counts do not mean "
        "confirmed safety or validated fraud accuracy."
    )


if __name__ == "__main__":
    main()
