
from pathlib import Path
import pandas as pd

# Locate the repository from this script.
ROOT = Path(__file__).resolve().parents[2]
DATA_PATH = ROOT / "data" / "raw" / "SMSSpamCollection"

if not DATA_PATH.exists():
    raise FileNotFoundError(
        f"Dataset not found: {DATA_PATH}"
    )

# UCI file has no header; columns are separated by tabs.
df = pd.read_csv(
    DATA_PATH,
    sep="\t",
    header=None,
    names=["label", "text"],
    encoding="latin-1",
    dtype=str
)

print("\nFIRST FIVE ROWS")
print(df.head())

print("\nDATASET SHAPE")
print(df.shape)

print("\nLABEL COUNTS")
print(df["label"].value_counts())

print("\nMISSING VALUES")
print(df.isna().sum())

print("\nDUPLICATE MESSAGES")
print(df["text"].duplicated().sum())

print("\nCOLUMN NAMES")
print(df.columns.tolist())
