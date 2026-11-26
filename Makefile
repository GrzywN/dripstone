.DEFAULT_GOAL := help
.PHONY: help setup dev lint typecheck analyze test build verify doctor docs-check status decisions

define NOT_CONFIGURED
	@echo "make $@ is not configured yet. Stage 7 fills it in after the stack is chosen." >&2
	@exit 1
endef

help:
	@echo "Product definition"
	@echo "  make status       pipeline progress"
	@echo "  make docs-check   consistency of product/, the index and the digests"
	@echo "  make doctor       environment and repository health"
	@echo "  make decisions    decision history from commit trailers"
	@echo "Implementation (stubs until stage 7)"
	@echo "  make setup dev lint typecheck analyze test build"
	@echo "  make verify       lint, typecheck, analyze, test, build, docs-check"

setup:
	$(NOT_CONFIGURED)

dev:
	$(NOT_CONFIGURED)

lint:
	$(NOT_CONFIGURED)

typecheck:
	$(NOT_CONFIGURED)

analyze:
	$(NOT_CONFIGURED)

test:
	$(NOT_CONFIGURED)

build:
	$(NOT_CONFIGURED)

verify: lint typecheck analyze test build docs-check

doctor:
	@bash scripts/doctor.sh

docs-check:
	@bash scripts/docs-check.sh

status:
	@bash scripts/status.sh

decisions:
	@git log --date=short --format='%h %ad %s%x09%(trailers:key=ADR,valueonly,separator=%x2C )' | awk -F'\t' '$$2 != "" { print $$1 "  [" $$2 "]" }'
