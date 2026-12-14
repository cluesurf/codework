# SAS

SAS is a batch statistical and clinical data-step language built around imperative row-by-row `DATA` steps and declarative `PROC` procedures backed by IEEE-754 double-precision numeric columns and disk-backed dataset streaming.

## Implementation notes

- Each `code.sas` defines reusable SAS macros (`%prime_sieve`, `%matrix_multiply_summary`, `%group_summary`) using base SAS `DATA` steps, `_temporary_` arrays, and `PROC MEANS` without add-on modules.
- Each `test.sas` loads `code.sas` via `%include`, runs deterministic boundary and reference checks, and signals failure with `abort cancel` on mismatch.
- SAS stores all numeric variables as 64-bit IEEE-754 doubles, preserving exact integer arithmetic up to `2^53` (covering the `N = 1000000` prime sum `37550402023` exactly).

## Trade-offs

- Out-of-memory dataset streaming and standardized statistical procedures suit regulated clinical and enterprise pipelines, while macro text expansion and commercial runtime licensing limit general algorithmic tooling.
