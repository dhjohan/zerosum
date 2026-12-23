## Summary

<!-- One paragraph: what and why -->

## Plan phase / step

<!-- e.g. Phase 1, PR 1/4 — migrations + triggers -->

## Changes

- [ ]

## Verification (paste raw outputs or link the CI run)

- [ ] `gofmt -l .` prints nothing
- [ ] `go build ./...` succeeds
- [ ] `go vet ./...` succeeds
- [ ] `go test -race -count=1 ./...` passes
- [ ] `gitleaks detect --source . --redact --exit-code 1` finds nothing
- [ ] `govulncheck ./...` reports no vulnerabilities
- [ ] CI green (lint, test, security jobs)

## Security

- [ ] No secrets, tokens, or local absolute paths committed
- [ ] New dependencies verified on the official registry (name, maintainer, license)
- [ ] No `--no-verify`, no force-push, no weakened checks to go green

## Reviewer notes
