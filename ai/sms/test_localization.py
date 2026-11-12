
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
FILE_PATH = ROOT / "ai" / "sms" / "warning_strings.json"


def test_localization_file():
    with open(FILE_PATH, encoding="utf-8") as f:
        strings = json.load(f)

    assert "en" in strings
    assert "or" in strings

    # Every English key must exist in the Odia draft.
    for key in strings["en"]:
        assert key in strings["or"]

    # No empty translations.
    for language in ["en", "or"]:
        for value in strings[language].values():
            assert value.strip()
