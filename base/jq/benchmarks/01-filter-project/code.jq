def filter_fast_passes:
  map(select(.status == "pass" and .median_microseconds < 50000))
  | sort_by(.median_microseconds, .language, .benchmark)
  | map({language, benchmark, median_microseconds});
