# Deposit check for Torch Dental

[Try the demo](https://shalaka003.github.io/torch-deposit-check/) · [One-page pilot](brief.pdf) · [Role](https://jobs.lever.co/torchdental/ad789ce5-1033-42bb-947a-c47394b9e08f)

A dental office receives $1,240. The suggested split adds up. Would you post it?

![Deposit review showing two offsetting differences](preview.png)

## Take a minute

1. Compare the payer advice with the proposed split. Correct the two $60 differences and queue the revision for a biller.
2. Try the $900 deposit without payer documentation. Assign a follow-up and read the practice update.
3. Open the repeat file. Even matching lines need a check against the existing ledger. Quarantine the replay and open the pilot plan.

## Why this decision

Torch’s Strategy and Operations Associate posting describes bringing revenue cycle management to market. Before asking another practice to adopt payment automation, I’d test whether the proposed split holds up against a biller’s independent review. The [CMS overview of payments and remittance advice](https://www.cms.gov/medicare/coding-billing/electronic-billing/health-care-payment-remittance-advice) explains the two records. This prototype makes no claim about Torch’s existing controls or performance.

## What I’d measure

Track incorrect proposals cleared for posting per reviewed proposal, including duplicate files. Separately measure total review and follow-up minutes per unique deposit, including unresolved cases. Compare the same practice, payer mix and dates. Track open exceptions after two business days, counting only deposits old enough to observe. See the brief for rollout gates.

## Run locally

Open index.html in a browser. No installation, server, external requests for data or credentials. State lasts until restart or refresh. Run `sqlite3 :memory: < analysis.sql` to reproduce the initial routes. All three sample batches have zero bank gap. Only 8042 has two known line differences. Missing values remain unknown.

## Limits

All examples are synthetic and deliberately selected for failure testing. Production would need authenticated source files, stable IDs, verified claim mappings, reversal and adjustment handling, duplicate protection, access controls and audit history. Uncertain matches require human review. Nothing posts or contacts a practice.

Built by [Shalaka Deshpande](https://www.linkedin.com/in/shalaka3/) as an independent work sample.
