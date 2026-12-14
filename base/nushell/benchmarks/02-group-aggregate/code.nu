export def group-passing-by-language []: table -> table {
  where status == "pass"
  | group-by language --to-table
  | each {|group|
      let durations = ($group.items | get median_microseconds)
      {
        language: $group.group
        pass_count: ($durations | length)
        average_microseconds: ($durations | math avg)
        median_microseconds: ($durations | math median)
      }
    }
  | sort-by average_microseconds language
}
