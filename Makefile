.PHONY: lint build-docs help

help:
	@echo "Targets: lint, build-docs"

lint:
	bash scripts/lint.sh

build-docs: lint
	bash scripts/build.sh
