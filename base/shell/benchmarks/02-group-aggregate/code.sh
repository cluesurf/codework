group_passing_by_language() {
  awk -F '\t' '
    $3 == "pass" {
      printf "%s\t%d\n", $1, $4 + 0
    }
  ' | LC_ALL=C sort -t '	' -k1,1 -k2,2n | awk -F '\t' '
    function flush_group(language, count, values, sum, average, middle, median) {
      if (count == 0) return
      average = sum / count
      middle = int(count / 2)
      if (count % 2 == 1) {
        median = values[middle + 1]
      } else {
        median = (values[middle] + values[middle + 1]) / 2
      }
      printf "%s\t%d\t%.2f\t%.2f\n", language, count, average, median
    }
    {
      if ($1 != current_language && count > 0) {
        flush_group(current_language, count, values, sum)
        count = 0
        sum = 0
      }
      current_language = $1
      count += 1
      values[count] = $2 + 0
      sum += $2 + 0
    }
    END {
      flush_group(current_language, count, values, sum)
    }
  ' | LC_ALL=C sort -t '	' -k3,3n -k1,1
}
