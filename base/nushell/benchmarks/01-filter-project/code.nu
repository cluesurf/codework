export def filter-fast-passes []: table -> table {
  where status == "pass" and median_microseconds < 50000
  | select language benchmark median_microseconds
  | sort-by median_microseconds language benchmark
}
