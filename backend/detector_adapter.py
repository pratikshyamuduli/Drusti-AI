
"""
Drusti AI — Day 2 detector integration.

Connects the API to:
- Debashree's offline URL detector
- Shakti's SMS spam-classification baseline

If a detector is unavailable, returns unable_to_assess.

No URLs are opened.
No messages are logged or stored.
"""

from functools import lru_cache
from pathlib import Path
import importlib.util


PROJECT_ROOT = Path(__file__).resolve().parent.parent

URL_DETECTOR_PATH = (
    PROJECT_ROOT / "ai" / "url" / "url_detector.py"
)

SMS_MODEL_PATH = (
    PROJECT_ROOT / "ai" / "sms" / "sms_model.joblib"
)


def unavailable_result(reason):
    """Use a cautious response when analysis is unavailable."""
    return {
        "risk_level": "unable_to_assess",
        "scam_type": "unknown",
        "signals": [],
        "reasons": [],
        "safe_actions": [
            "Do not share OTPs or passwords.",
            "Verify important claims independently.",
        ],
        "limitations": reason,
    }


@lru_cache(maxsize=1)
def load_url_analyzer():
    """Load Debashree's existing Python detector."""

    if not URL_DETECTOR_PATH.is_file():
        raise FileNotFoundError("URL detector unavailable")

    spec = importlib.util.spec_from_file_location(
        "drusti_url_detector",
        URL_DETECTOR_PATH,
    )

    if spec is None or spec.loader is None:
        raise RuntimeError("Cannot load URL detector")

    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)

    return module.analyze_url


@lru_cache(maxsize=1)
def load_text_analyzer():
    """Load Shakti's SMS/email detector."""

    detector_path = (
        PROJECT_ROOT / "ai" / "sms" / "text_detector.py"
    )

    if not detector_path.is_file():
        raise FileNotFoundError(
            "SMS/email text detector unavailable"
        )

    spec = importlib.util.spec_from_file_location(
        "drusti_text_detector",
        detector_path,
    )

    if spec is None or spec.loader is None:
        raise RuntimeError(
            "Cannot load SMS/email detector"
        )

    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)

    return module.analyze_text

@lru_cache(maxsize=1)
def load_sms_model():
    """Load Shakti's trusted locally generated model."""

    if not SMS_MODEL_PATH.is_file():
        raise FileNotFoundError("SMS model unavailable")

    import joblib

    return joblib.load(SMS_MODEL_PATH)


def analyze_url_payload(url):
    """Analyze a URL without fetching the destination."""

    try:
        detector = load_url_analyzer()
        result = detector(url)

        if not isinstance(result, dict):
            raise ValueError("Unexpected URL result")

        required = {
            "risk_level",
            "scam_type",
            "signals",
            "reasons",
            "safe_actions",
            "limitations",
        }

        if not required.issubset(result):
            raise ValueError("Incomplete URL result")

        return result

    except Exception:
        return unavailable_result(
            "URL analysis is currently unavailable. "
            "Verify the destination independently."
        )



def analyze_text_payload(text, source, subject=""):
    """
    Connect FastAPI to Shakti's SMS/email detector.
    """

    try:
        detector = load_text_analyzer()

        result = detector(
            text=text,
            source=source,
            subject=subject,
        )

        required_fields = {
            "risk_level",
            "scam_type",
            "signals",
            "reasons",
            "safe_actions",
            "limitations",
        }

        if not isinstance(result, dict):
            raise ValueError("Invalid detector response")

        if not required_fields.issubset(result):
            raise ValueError("Incomplete detector response")

        return result

    except Exception:
        return unavailable_result(
            "SMS/email analysis is currently unavailable. "
            "Verify important claims independently."
        )
