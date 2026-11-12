
from pathlib import Path
import pandas as pd

# Location of the downloaded dataset
DATASET = Path("data/raw/PhiUSIIL_Phishing_URL_Dataset.csv")

if not DATASET.exists():
    print("Dataset not found. Check data/raw/ first.")
    raise SystemExit(1)

# We only need the URL and its official label
df = pd.read_csv(
    DATASET,
    usecols=["URL", "label"]
)

print("Total rows:", len(df))
print("\nColumn names:")
print(df.columns.tolist())

print("\nLabel counts:")
print(df["label"].value_counts())

print("\nMissing values:")
print(df.isna().sum())

print("\nNumber of duplicated URLs:")
print(df["URL"].duplicated().sum())

print("\nLabel meaning:")
print("1 = legitimate")
print("0 = phishing")

# Avoid displaying live malicious URLs in a clickable terminal.
print("\nFirst five label values:")
print(df["label"].head().tolist())
