
from pathlib import Path

import joblib


ROOT = Path(__file__).resolve().parents[2]
MODEL_PATH = ROOT / "ai" / "sms" / "sms_model.joblib"


def test_model_file_exists():
    assert MODEL_PATH.exists()


def test_model_predicts_valid_label():
    model = joblib.load(MODEL_PATH)

    prediction = model.predict([
        "Your meeting is scheduled for tomorrow."
    ])[0]

    assert prediction in [0, 1]


def test_model_handles_sms_text():
    model = joblib.load(MODEL_PATH)

    results = model.predict([
        "Hello, are you coming?",
        "Urgent! Claim a prize now."
    ])

    assert len(results) == 2
