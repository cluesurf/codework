function parse_positive(String $text) >> Integer {
  $value = Integer($text)
  if $value <= 0 {
    fail("Expected positive integer, got ${text}")
  }
  $value
}

plan demo::safe_parse(String $text) {
  $res = catch_errors() || { parse_positive($text) }
  $fallback = if $res =~ Error { 0 } else { $res }
  return $fallback
}
