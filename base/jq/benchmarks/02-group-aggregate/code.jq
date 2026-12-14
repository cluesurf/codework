def compute_median:
  sort
  | length as $count
  | if ($count % 2) == 1 then
      .[($count / 2 | floor)]
    else
      (.[($count / 2) - 1] + .[($count / 2)]) / 2
    end;

def group_passing_by_language:
  map(select(.status == "pass"))
  | sort_by(.language)
  | group_by(.language)
  | map({
      language: .[0].language,
      pass_count: length,
      average_microseconds: (map(.median_microseconds) | add / length),
      median_microseconds: (map(.median_microseconds) | compute_median)
    })
  | sort_by(.average_microseconds, .language);
