let positive_floor = 7 // 2
let negative_floor = -7 // 2
let both_negative_floor = -7 // -2
let truncated_toward_zero = (-7 / 2 | into int)

print {
  positive_floor: $positive_floor
  negative_floor: $negative_floor
  both_negative_floor: $both_negative_floor
  truncated_toward_zero: $truncated_toward_zero
}
