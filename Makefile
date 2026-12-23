.PHONY: help build fmt vet lint test sec verify dev clean

APP ?= zerosum

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-12s %s\n", $$1, $$2}'

build: ## Build all packages
	go build ./...

fmt: ## Check formatting (fails if files are unformatted)
	@out=$$(gofmt -l .); if [ -n "$$out" ]; then echo "gofmt issues:"; echo "$$out"; exit 1; fi; echo "fmt ok"

vet: ## Run go vet
	go vet ./...

lint: ## Run golangci-lint (pinned version per CI)
	golangci-lint run

test: ## Run unit tests with the race detector
	go test -race -count=1 ./...

sec: ## Run secret scan + dependency vulnerability check
	gitleaks detect --source . --redact --exit-code 1
	govulncheck ./...

verify: fmt vet test sec ## Run the full local verification suite (Definition of Done)

dev: ## Bring up local infrastructure (Postgres, Redpanda, ...) — fails loudly until docker-compose.yml exists
	docker compose up -d

clean: ## Remove build outputs
	rm -rf bin/ dist/
