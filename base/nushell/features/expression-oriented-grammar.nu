def parity [value: int]: nothing -> string {
  let label = if ($value mod 2 == 0) {
    "even"
  } else {
    "odd"
  }
  $label
}

print (parity 4)
print (parity 7)
