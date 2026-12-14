filter_fast_passes() {
  awk -F '\t' '
    $3 == "pass" && ($4 + 0) < 50000 {
      printf "%s\t%s\t%d\n", $1, $2, $4 + 0
    }
  ' | LC_ALL=C sort -t '	' -k3,3n -k1,1 -k2,2
}
