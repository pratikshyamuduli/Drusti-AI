
from pathlib import Path
import joblib

ROOT = Path(__file__).resolve().parents[2]

MODEL_PATH = ROOT / "ai" / "sms" / "sms_model.joblib"

model = joblib.load(MODEL_PATH)

examples = [
    "Your class starts at 10 AM tomorrow.",
    "Urgent! Claim your reward before midnight.",
    "Your appointment is confirmed.",
    "Your account will be blocked. Verify your KYC now.",
]

for message in examples:
    prediction = model.predict([message])[0]

    if prediction == 1:
        label = "SPAM PATTERN"
    else:
        label = "HAM PATTERN"

    print("\nMessage:", message)
    print("Model prediction:", label)
