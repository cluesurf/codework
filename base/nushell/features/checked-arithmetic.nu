# Nushell checks 64-bit integer overflow at runtime instead of wrapping.
def checked-add-u8 [left: int, right: int]: nothing -> int {
  let sum = $left + $right
  if $sum < 0 or $sum > 255 {
    error make { msg: $"u8 overflow: ($left) + ($right) exceeds 255" }
  }
  $sum
}

print (checked-add-u8 200 50)

let u8_overflow = try {
  checked-add-u8 250 10
} catch {|error_record|
  $error_record.msg
}
print $u8_overflow

let int64_overflow = try {
  9223372036854775807 + 1
} catch {|error_record|
  $error_record.msg
}
print $int64_overflow
