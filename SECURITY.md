# Security Policy

ZeroSum is a public engineering project. Security reports are taken seriously
even though this is a portfolio codebase — ledger correctness *is* security.

## Reporting a vulnerability

**Do not open a public issue for security problems.**

Use GitHub's private vulnerability reporting instead:

1. Open the repository's **Security** tab.
2. Click **Report a vulnerability**.
3. Include impact, reproduction steps, and any proof of concept.

If you cannot use private vulnerability reporting, contact the repository owner
through GitHub's private messaging.

## What is in scope

- Money-movement correctness: double spends, lost events, unbalanced postings,
  broken idempotency, or anything that can move funds incorrectly.
- Vulnerabilities in shipped code, dependencies, CI, or workflows.
- Leaked secrets (report privately — we will rotate and purge them).

## What is not in scope

- Findings from automated scanners without a working proof of concept.
- Issues in dependencies with no realistic impact on this project.

## Response

- We aim to acknowledge reports promptly and keep reporters informed.
- We may ask for a disclosure delay while a fix ships.
- There is no bounty program for this repository.

## Secret hygiene

Every push and pull request is scanned with gitleaks in CI. If you discover a
committed secret, report it privately using the process above.
