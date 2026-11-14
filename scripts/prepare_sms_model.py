
"""Prepare the SMS ML model during deployment."""

from pathlib import Path
import hashlib
import io
import subprocess
import sys
import urllib.request
import zipfile

ROOT = Path(__file__).resolve().parents[1]

DATA_PATH = ROOT / "data" / "raw" / "SMSSpamCollection"
MODEL_PATH = ROOT / "ai" / "sms" / "sms_model.joblib"

DATASET_URL = (
    "https://archive.ics.uci.edu/static/public/"
    "228/sms+spam+collection.zip"
)

EXPECTED_ZIP_SHA256 = (
    "1587ea43e58e82b14ff1f5425c88e17f8496bfcdb67a583dbff9eefaf9963ce3"
)

EXPECTED_DATA_SHA256 = (
    "7d039a24a6083ed9ef0f806ebad56bbb976e3aeb8de05669173bfdc"
    "4996c239d"
)


def sha256(data):
    return hashlib.sha256(data).hexdigest()


def main():
    print("Preparing Drusti AI SMS model...", flush=True)

    DATA_PATH.parent.mkdir(parents=True, exist_ok=True)

    if DATA_PATH.exists():
        print("Checking existing dataset...", flush=True)
        dataset = DATA_PATH.read_bytes()
    else:
        print("Downloading official UCI dataset...", flush=True)

        with urllib.request.urlopen(DATASET_URL, timeout=60) as response:
         archive = response.read(10 * 1024 * 1024 + 1)
        if len(archive) > 10 * 1024 * 1024:
            raise RuntimeError("Dataset archive exceeds size limit")

        if sha256(archive) != EXPECTED_ZIP_SHA256:
            raise RuntimeError("Dataset ZIP SHA-256 mismatch")

        with zipfile.ZipFile(io.BytesIO(archive)) as zf:
            if "SMSSpamCollection" not in zf.namelist():
                raise RuntimeError("Dataset file missing from ZIP")

            dataset = zf.read("SMSSpamCollection")

        if sha256(dataset) != EXPECTED_DATA_SHA256:
            raise RuntimeError("Dataset SHA-256 mismatch")

        DATA_PATH.write_bytes(dataset)

    if sha256(dataset) != EXPECTED_DATA_SHA256:
        raise RuntimeError("Dataset integrity verification failed")

    print("Dataset integrity verified.", flush=True)

    print("Training SMS model...", flush=True)

    subprocess.run(
        [sys.executable, "-m", "ai.sms.train_model"],
        cwd=ROOT,
        check=True,
    )

    if not MODEL_PATH.is_file() or MODEL_PATH.stat().st_size == 0:
        raise RuntimeError("SMS model was not generated")

    print("SMS model generated successfully.", flush=True)
    print("Model path:", MODEL_PATH, flush=True)
    print("Model SHA-256:", sha256(MODEL_PATH.read_bytes()), flush=True)


if __name__ == "__main__":
    main()
