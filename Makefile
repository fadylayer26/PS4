.PHONY: preflight build test upstream-cpu
preflight:
	bash scripts/preflight.sh
build:
	bash scripts/build-tests-ram.sh
test: build
upstream-cpu:
	bash scripts/run-upstream-arm64-tests.sh
