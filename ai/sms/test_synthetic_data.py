
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[2]
DATA_PATH = ROOT / "data" / "synthetic_sms_examples.csv"


def test_synthetic_file_exists():
    assert DATA_PATH.exists()


def test_required_columns():
    df = pd.read_csv(DATA_PATH)

    required = {
        "id",
        "channel",
        "language",
        "text",
        "label",
        "theme",
        "source_id",
        "template_group",
    }

    assert required.issubset(df.columns)


def test_labels_are_valid():
    df = pd.read_csv(DATA_PATH)

    valid_labels = {"suspected_scam", "ordinary"}

    assert set(df["label"]).issubset(valid_labels)


def test_synthetic_messages_are_not_empty():
    df = pd.read_csv(DATA_PATH)

    assert not df["text"].isna().any()
    assert df["text"].str.strip().ne("").all()
