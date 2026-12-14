# Make

Make is a timestamp-driven build automation language that pairs declarative target-prerequisite dependency rules with tab-indented shell recipes and lazy or immediate variable assignment.

## Implementation notes

- Pure rules and parameter defaults live in `code.mk`, invoked and verified by `test.mk` via `make -s -f`.
- Multi-environment service configuration uses conditional `ifeq` presets (`dev` and `prod`) combined with `override`-safe command-line variable precedence (`?=`).
- Policy validation evaluates all four invariants in a dedicated `validate` target and exits non-zero when any rule fails.
- The 3-stage build DAG defines real file targets (`build/app.bin`, `build/test-report.json`, and `dist/service-1.0.0.tar.gz`) inside `{buildDirectory}` so Make orders stages and skips up-to-date outputs automatically.

## Trade-offs

- Ubiquitous POSIX availability and minimal startup overhead make Make dependable for small dependency graphs.
- Untyped string variables, whitespace sensitivity, and tab-indented recipes make complex policy logic fragile at scale.
