
"""
Drusti AI - Backend detector adapter
Owner: Srusti
Updated: November 13, 2026

Connects:
1. Debashree's URL detector
2. Debashree's message-link analysis
3. Shakti's SMS/email detector

All public analysis responses retain six fields.

No suspicious URLs are opened.
No raw messages or tokens are logged.
"""

from functools import lru_cache
from pathlib import Path
import importlib.util
import sys


PROJECT_ROOT = Path(__file__).resolve().parent.parent

if str(PROJECT_ROOT) not in sys.path:
    sys.path.insert(0, str(PROJECT_ROOT))
    
URL_DETECTOR_PATH = (
    PROJECT_ROOT / "ai" / "url" / "url_detector.py"
)

LOOKALIKE_REFERENCE_PATH = (
    PROJECT_ROOT / "ai" / "url" / "lookalike_reference.py"
)

CURATED_OFFICIAL_HOSTS = (
    "cybercrime.gov.in",
    "cms.rbi.org.in",
)

TEXT_DETECTOR_PATH = (
    PROJECT_ROOT / "ai" / "sms" / "text_detector.py"
)

ODIA_DETECTOR_PATH = (
    PROJECT_ROOT / "ai" / "sms" / "odia_rules.py"
)

LINK_ANALYSIS_PATH = (
    PROJECT_ROOT / "ai" / "url" / "link_analysis.py"
)

SMS_MODEL_PATH = (
    PROJECT_ROOT / "ai" / "sms" / "sms_model.joblib"
)

REQUIRED_FIELDS = {
    "risk_level",
    "scam_type",
    "signals",
    "reasons",
    "safe_actions",
    "limitations",
}

RISK_RANK = {
    "unable_to_assess": -1,
    "low": 0,
    "medium": 1,
    "high": 2,
}

MAX_ANALYZED_LINKS = 10


def unavailable_result(reason):
    """Return the standard cautious six-field response."""

    return {
        "risk_level": "unable_to_assess",
        "scam_type": "unknown",
        "signals": [],
        "reasons": [],
        "safe_actions": [
            "Do not share OTPs, passwords, or PINs.",
            "Verify important claims independently.",
        ],
        "limitations": reason,
    }


def validate_result(result):
    """Validate detector output before returning it."""

    if not isinstance(result, dict):
        raise ValueError("Detector response must be a dictionary")

    if set(result.keys()) != REQUIRED_FIELDS:
        raise ValueError("Detector response fields do not match API")

    if result["risk_level"] not in RISK_RANK:
        raise ValueError("Invalid risk level")

    if not isinstance(result["scam_type"], str):
        raise ValueError("Invalid scam category")

    for field in ("signals", "reasons", "safe_actions"):
        if not isinstance(result[field], list):
            raise ValueError(f"Invalid {field}")

        if not all(isinstance(item, str) for item in result[field]):
            raise ValueError(f"Invalid {field} entry")

    if not isinstance(result["limitations"], str):
        raise ValueError("Invalid limitations")

    return result


def load_python_function(path, module_name, function_name):
    """Load a detector from an existing Python file."""

    if not path.is_file():
        raise FileNotFoundError(f"Missing detector: {path.name}")

    spec = importlib.util.spec_from_file_location(
        module_name,
        path,
    )

    if spec is None or spec.loader is None:
        raise RuntimeError("Cannot load detector module")

    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)

    function = getattr(module, function_name)

    if not callable(function):
        raise RuntimeError("Detector function is not callable")

    return function


@lru_cache(maxsize=1)
def load_url_analyzer():
    """Load Debashree's URL detector."""

    return load_python_function(
        URL_DETECTOR_PATH,
        "drusti_url_detector",
        "analyze_url",
    )

@lru_cache(maxsize=1)
def load_lookalike_comparator():
    """Load Debashree's lookalike-domain reference."""

    return load_python_function(
        LOOKALIKE_REFERENCE_PATH,
        "drusti_lookalike_reference",
        "compare_with_curated_domain",
    )

@lru_cache(maxsize=1)
def load_text_analyzer():
    """Load Shakti's SMS/email detector."""

    return load_python_function(
        TEXT_DETECTOR_PATH,
        "drusti_text_detector",
        "analyze_text",
    )

@lru_cache(maxsize=1)
def load_odia_analyzer():
    """Load Shakti's November 16 Odia detector."""

    return load_python_function(
        ODIA_DETECTOR_PATH,
        "drusti_odia_detector",
        "analyze_odia",
    )

@lru_cache(maxsize=1)
def load_message_link_analyzer():
    """Load Debashree's link extraction/analysis helper."""

    if not LINK_ANALYSIS_PATH.is_file():
        raise FileNotFoundError("Link analysis module unavailable")

    # This backend is normally started from the backend/
    # directory. Debashree's helper imports ai.url modules,
    # so the repository root must be on Python's import path.
    root = str(PROJECT_ROOT)

    if root not in sys.path:
        sys.path.insert(0, root)

    from ai.url.link_analysis import analyze_message_links

    return analyze_message_links


@lru_cache(maxsize=1)
def load_sms_model():
    """Load Shakti's locally supplied trusted model."""

    if not SMS_MODEL_PATH.is_file():
        raise FileNotFoundError("SMS model unavailable")

    import joblib

    return joblib.load(SMS_MODEL_PATH)

def add_lookalike_evidence(url, result):
    """Add conservative lookalike evidence without changing risk."""

    comparator = load_lookalike_comparator()

    for official_host in CURATED_OFFICIAL_HOSTS:
        comparison = comparator(url, official_host)

        if comparison.get("status") != "review":
            continue

        signal = comparison.get("signal")
        reason = comparison.get("reason")

        if signal and signal not in result["signals"]:
            result["signals"].append(signal)

        if reason and reason not in result["reasons"]:
            result["reasons"].append(reason)

        action = (
            "Verify the destination through an independently "
            "located official website."
        )

        if action not in result["safe_actions"]:
            result["safe_actions"].append(action)

    return validate_result(result)

def analyze_url_payload(url):
    """Analyze a single URL without visiting it."""

    try:
        detector = load_url_analyzer()
        result = detector(url)

        result = add_lookalike_evidence(url, result)

        return validate_result(result)

    except Exception:
        return unavailable_result(
            "URL analysis is currently unavailable. "
            "Verify the destination independently."
        )

def stronger_risk(first, second):
    """Keep the stronger valid risk level."""

    if second == "unable_to_assess":
        return first

    if first == "unable_to_assess":
        return second

    if RISK_RANK[second] > RISK_RANK[first]:
        return second

    return first


def combine_text_and_links(text_result, link_records):
    """
    Combine text and embedded-link warning indicators.

    Strong link warnings can raise concern, but an
    unassessable link must not be called safe.
    """

    result = {
        "risk_level": text_result["risk_level"],
        "scam_type": text_result["scam_type"],
        "signals": list(text_result["signals"]),
        "reasons": list(text_result["reasons"]),
        "safe_actions": list(text_result["safe_actions"]),
        "limitations": text_result["limitations"],
    }

    if not link_records:
        return result

    if len(link_records) > MAX_ANALYZED_LINKS:
        result["limitations"] += (
            " Only the first 10 extracted links "
            "were included in this combined assessment."
        )

    selected = link_records[:MAX_ANALYZED_LINKS]

    for index, item in enumerate(selected, start=1):
        analysis = item.get("analysis", {})

        try:
            validate_result(analysis)
        except ValueError:
            result["limitations"] += (
                " One extracted link could not be assessed."
            )
            continue

        result["risk_level"] = stronger_risk(
            result["risk_level"],
            analysis["risk_level"],
        )

        for signal in analysis["signals"]:
            if signal not in result["signals"]:
                result["signals"].append(signal)

        for reason in analysis["reasons"]:
            description = f"Embedded link {index}: {reason}"

            if description not in result["reasons"]:
                result["reasons"].append(description)

        if (
            analysis["risk_level"] != "low"
            and analysis["risk_level"] != "unable_to_assess"
        ):
            action = (
                "Do not open embedded links until you "
                "independently verify their destinations."
            )

            if action not in result["safe_actions"]:
                result["safe_actions"].append(action)

    result["limitations"] += (
        " Embedded links were analyzed offline using "
        "URL structure only. Sender addresses are "
        "unverified user-provided information. "
        "Results are not proof of fraud or safety."
    )

    return validate_result(result)


def analyze_text_payload(text, source, subject="", sender=""):
    """
    Analyze SMS/email content and embedded links.

    The sender comparison applies to emails only.

    Output always uses the agreed six-field structure.
    """

        # Select the conservative Odia detector when
    # Odia-script characters are present.
    combined_input = (
        f"{subject}\n{text}"
        if source == "email" and subject
        else text
    )

    has_odia_script = any(
        "\u0B00" <= character <= "\u0B7F"
        for character in combined_input
    )

    if has_odia_script:
        try:
            detector = load_odia_analyzer()

            text_result = validate_result(
                detector(
                    text=combined_input,
                    source=source,
                )
            )

        except Exception:
            return unavailable_result(
                "Odia risk analysis is currently "
                "unavailable. The message was not "
                "classified as safe. Verify important "
                "claims independently."
            )

    else:
        try:
            detector = load_text_analyzer()

            text_result = validate_result(
                detector(
                    text=text,
                    source=source,
                    subject=subject,
                )
            )

        except Exception:
            return unavailable_result(
                "SMS/email analysis is currently "
                "unavailable. Verify important "
                "claims independently."
            )
        
    try:
        link_analyzer = load_message_link_analyzer()

        claimed_sender = sender if source == "email" else ""

        link_records = link_analyzer(
            text,
            sender=claimed_sender,
        )

        if not isinstance(link_records, list):
            raise ValueError("Invalid link-analysis result")

        return combine_text_and_links(
            text_result,
            link_records,
        )

    except Exception:
        text_result["limitations"] += (
            " Embedded-link analysis is currently "
            "unavailable."
        )

        return text_result
