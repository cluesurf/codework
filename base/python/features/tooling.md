# Python Tooling

Formatters language servers package managers testing and diagnostics.

## Coverage instrumentation

- Feature slug: `coverage-instrumentation`
- Support: built in

Record line branch or region execution coverage directly from compiler flags.

## Documentation tests

- Feature slug: `documentation-tests`
- Support: built in

Extract and execute examples from documentation.

## Interactive REPL

- Feature slug: `interactive-repl`
- Support: built in

Evaluate expressions and inspect live definitions interactively in a shell.

## Built in package manager

- Feature slug: `package-manager`
- Support: library
- Reference: https://docs.python.org/3/

pip ships with CPython while uv and Poetry lead modern workflows.

## Language server protocol

- Feature slug: `language-server`
- Support: library
- Reference: https://docs.python.org/3/

External LSPs (pyright, basedpyright, pylsp).

## Official code formatter

- Feature slug: `formatter`
- Support: library
- Reference: https://docs.python.org/3/

Community standard via ruff format or black.
