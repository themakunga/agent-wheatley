.PHONY: check test

check: test
	nix develop --command pre-commit run --all-files

test:
	bash tests/scripts.bash
