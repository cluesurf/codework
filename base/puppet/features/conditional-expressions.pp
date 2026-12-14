$temp = 22
$tier = if $temp >= 30 {
  'hot'
} elsif $temp >= 15 {
  'mild'
} else {
  'cold'
}

notice($tier)
