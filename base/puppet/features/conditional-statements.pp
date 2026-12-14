function record_sign(Integer $n, Array[String] $log) >> Array[String] {
  if $n > 0 {
    $log + ['pos']
  } elsif $n == 0 {
    $log + ['zero']
  } else {
    $log + ['neg']
  }
}

$entries = record_sign(-3, [])
