function safe_divides(Integer $divisor, Integer $dividend) >> Boolean {
  $divisor != 0 and ($dividend % $divisor == 0)
}

$safe_zero = safe_divides(0, 10)
$short_or  = true or fail('right side skipped')
notice("safe_zero=${safe_zero}, short_or=${short_or}")
