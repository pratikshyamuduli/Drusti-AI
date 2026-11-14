
# Drusti AI — SMS Model Deployment

## Purpose

Drusti AI uses a baseline machine-learning model to support
SMS scam and spam detection.

The model is trained during the Render build process.

The raw dataset and generated model artifact are not committed
to GitHub.

## Dataset Source

Dataset: SMS Spam Collection v.1

Provider: UCI Machine Learning Repository

Dataset page:
https://archive.ics.uci.edu/dataset/228/sms+spam+collection

Download:
https://archive.ics.uci.edu/static/public/228/sms+spam+collection.zip

The dataset contains 5,574 labeled SMS messages.

Labels:
- ham: legitimate messages
- spam: spam messages

The original collection combines messages from multiple
sources, as described in the dataset's accompanying readme.

## Attribution

SMS Spam Collection dataset.

Original research reference:

Almeida, T. A., Hidalgo, J. M. G., and Yamakami, A.
Contributions to the Study of SMS Spam Filtering:
New Collection and Results.
Proceedings of the 2011 ACM Symposium on Document Engineering.

Dataset attribution and licensing should follow the terms
published by the UCI Machine Learning Repository.

## Dataset Integrity

Expected downloaded ZIP SHA-256:

1587ea43e58e82b14ff1f5425c88e17f8496bfcdb67a583dbff9eefaf9963ce3

Expected extracted dataset SHA-256:

7d039a24a6083ed9ef0f806ebad56bbb976e3aeb8de05669173bfdc4996c239d

The deployment script checks these values before training.

## Training

Training command:

python -m ai.sms.train_model

Deployment preparation command:

python scripts/prepare_sms_model.py

Model output:

ai/sms/sms_model.joblib

The model uses TF-IDF features and logistic regression.

## Local Evaluation

Cleaned examples: 5,157

Training examples: 4,125

Testing examples: 1,032

Accuracy: 97.97%

These results come from the local held-out evaluation.

They do not establish equivalent performance on real-world
fraud messages, regional languages, or new scam patterns.

## Deployment Notes

The Render build must install backend dependencies before
running the preparation script.

The generated model is stored in the deployed filesystem.

The application must not download or train the model
during an incoming API request.

The dataset and model artifact must remain excluded from Git.

## Limitations

The dataset is primarily English-language SMS spam data.

Spam classification is not the same as comprehensive scam
detection.

Drusti AI combines machine-learning signals with
explainable detection rules.

Results are automated warnings, not proof of fraud or safety.
