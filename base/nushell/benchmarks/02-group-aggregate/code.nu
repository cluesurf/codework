export def group-passing-by-language []: table -> table {
  where status == "pass"
  | group-by language
  | items {|language, rows|
      let durations = ($rows | get median_microseconds)
      {
        language: $language
        pass_count: ($durations | length)
        average_microseconds: ($durations | math avg)
        median_microseconds: ($durations | math median)
      }
    }
  | sort-by average_microseconds language
}
