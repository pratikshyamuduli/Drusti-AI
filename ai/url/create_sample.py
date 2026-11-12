
from pathlib import Path
import pandas as pd

source = Path(
    "data/raw/PhiUSIIL_Phishing_URL_Dataset.csv"
)

if not source.exists():
    raise FileNotFoundError("Download the UCI CSV first.")

df = pd.read_csv(
    source,
    usecols=["URL", "label"]
)

df = df.dropna(subset=["URL", "label"])
df = df.drop_duplicates(subset=["URL"])

# Verify that both official classes exist
assert {0, 1}.issubset(set(df["label"]))

# 100 examples from each class
legitimate = df[df["label"] == 1].sample(
    n=100, random_state=42
)

phishing = df[df["label"] == 0].sample(
    n=100, random_state=42
)

sample = pd.concat(
    [legitimate, phishing],
    ignore_index=True
)

sample = sample.sample(
    frac=1, random_state=42
).reset_index(drop=True)

output = Path("data/raw/url_research_sample.csv")
sample.to_csv(output, index=False)

print("Sample created:", output)
print("Total examples:", len(sample))
print(sample["label"].value_counts().to_dict())
