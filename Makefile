UV_RUN = uv run
PYTHON_VERSION = 3.13
.phony = install, run, debug, clean, lint

install:
	uv sync

run: install
	$(UV_RUN) python -m src [--functions_definition <function_definition_file>] [--input <input_file>] [--
	output <output_file>]

debug:
	$(UV_RUN) python -m pdb 

clean:
	rm -rf  .venv
	rm -rf uv.lock

lint:
	flake8 .
	 mypy . --warn-return-any
	 --warn-unused-ignores --ignore-missing-imports --disallow-untyped-defs
	--check-untyped-defs