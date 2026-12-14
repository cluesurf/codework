def dynamic-sequence []: nothing -> list<int> {
  mut slot: any = 10
  let sum = $slot + 5

  $slot = "ten"
  let text_length = ($slot | str length)

  [$sum, $text_length]
}

print (dynamic-sequence)
