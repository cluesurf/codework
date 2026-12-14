# Running `roc check` reports exact file, line, and column spans along with
# fix-it suggestions such as `Did you mean total_count?` for typos like `total_cout`.
module [double_total]

double_total : I64 -> I64
double_total = |base|
    total_count = base + 1
    # Misspelling `total_cout * 2` emits an actionable rename suggestion to `total_count`.
    total_count * 2

expect double_total(20) == 42
