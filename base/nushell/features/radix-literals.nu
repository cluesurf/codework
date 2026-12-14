let binary_value = 0b101010
let octal_value = 0o52
let hex_value = 0x2A
let all_equal = ($binary_value == $octal_value) and ($octal_value == $hex_value)

print [$binary_value, $octal_value, $hex_value]
print $all_equal
