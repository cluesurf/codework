def record-sign [n: int, initial_log: list<string>]: nothing -> list<string> {
  mut log = $initial_log
  if $n > 0 {
    $log = ($log | append "pos")
  } else if $n == 0 {
    $log = ($log | append "zero")
  } else {
    $log = ($log | append "neg")
  }
  $log
}

print (record-sign 4 [])
print (record-sign 0 [])
print (record-sign -9 [])
