
# Nov 11 - Debashree Dataset Notes

## Dataset
PhiUSIIL Phishing URL (Website)

## Source
UCI Machine Learning Repository
https://archive.ics.uci.edu/dataset/967/phiusiil+phishing+url+dataset

## Dataset creators
Arvind Prasad and Shalini Chandra

## License
Creative Commons Attribution 4.0

## Label meanings
- 1 = legitimate
- 0 = phishing

## Intended MVP usage
- Research URL structure
- Inspect offline URL patterns
- Evaluate URL-only rules in later work

## Limitations
- Dataset labels are research labels, not live verification.
- No live phishing URL should be opened.
- HTML/page-source features are not available to a URL-only detector.
- URL structure alone cannot prove that a site is fraudulent.
- Today's detector is a rules-based baseline, not a trained model.

## Research sample
- 100 legitimate-labelled URLs
- 100 phishing-labelled URLs
- Random seed: 42
- Sampling performed after removing duplicate URL strings
- Stored locally, not committed to GitHub
