
from pathlib import Path
import re

import joblib
import pandas as pd

from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import (
    accuracy_score,
    classification_report,
    confusion_matrix,
)
from sklearn.model_selection import train_test_split
from sklearn.pipeline import Pipeline

ROOT = Path(__file__).resolve().parents[2]

DATA_PATH = ROOT / "data" / "raw" / "SMSSpamCollection"
MODEL_PATH = ROOT / "ai" / "sms" / "sms_model.joblib"
REPORT_PATH = ROOT / "docs" / "shakti" / "baseline_report.txt"

MODEL_VERSION = "sms-baseline-v0.1"


def normalize_text(text):
    """Normalize spacing for deduplication."""
    text = str(text).strip().lower()
    return re.sub(r"\s+", " ", text)


def load_and_clean_data():
    df = pd.read_csv(
        DATA_PATH,
        sep="\t",
        header=None,
        names=["label", "text"],
        encoding="latin-1",
        dtype=str,
    )

    # Keep only known label values.
    df = df[df["label"].isin(["ham", "spam"])].copy()

    # Remove empty text.
    df = df.dropna(subset=["text"])
    df["text"] = df["text"].str.strip()
    df = df[df["text"] != ""].copy()

    # Avoid identical messages in train and test.
    df["normalized_text"] = df["text"].map(normalize_text)
    df = df.drop_duplicates(subset=["normalized_text"])

    # Classification target.
    df["target"] = df["label"].map({
        "ham": 0,
        "spam": 1,
    })

    return df


def main():
    df = load_and_clean_data()

    X = df["text"]
    y = df["target"]

    # 80% training, 20% holdout testing.
    X_train, X_test, y_train, y_test = train_test_split(
        X,
        y,
        test_size=0.20,
        random_state=42,
        stratify=y,
    )

    model = Pipeline([
        (
            "tfidf",
            TfidfVectorizer(
                ngram_range=(1, 2),
                lowercase=True
            ),
        ),
        (
            "classifier",
            LogisticRegression(
                max_iter=1000,
                class_weight="balanced",
                random_state=42,
            ),
        ),
    ])

    print("Training model...")
    model.fit(X_train, y_train)

    predictions = model.predict(X_test)

    accuracy = accuracy_score(y_test, predictions)
    report = classification_report(
        y_test,
        predictions,
        labels=[0, 1],
        target_names=["ham", "spam"],
        zero_division=0,
    )
    matrix = confusion_matrix(
        y_test,
        predictions,
        labels=[0, 1]
    )

    output = (
        f"Model version: {MODEL_VERSION}\n"
        f"Cleaned examples: {len(df)}\n"
        f"Training examples: {len(X_train)}\n"
        f"Testing examples: {len(X_test)}\n\n"
        f"Accuracy: {accuracy:.4f}\n\n"
        f"Classification report:\n{report}\n\n"
        f"Confusion matrix [ham, spam]:\n{matrix}\n"
    )

    MODEL_PATH.parent.mkdir(parents=True, exist_ok=True)
    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)

    # Keep model binary locally until approved for sharing.
    joblib.dump(model, MODEL_PATH)
    REPORT_PATH.write_text(output, encoding="utf-8")

    print(output)
    print("Saved model to:", MODEL_PATH)
    print("Saved report to:", REPORT_PATH)


if __name__ == "__main__":
    main()
