; Clamp value to [low, high] inside a brace-delimited function block
define i32 @clamp(i32 %value, i32 %low, i32 %high) {
entry:
  %too_low = icmp slt i32 %value, %low
  br i1 %too_low, label %ret_low, label %check_high

ret_low:
  ret i32 %low

check_high:
  %too_high = icmp sgt i32 %value, %high
  br i1 %too_high, label %ret_high, label %ret_val

ret_high:
  ret i32 %high

ret_val:
  ret i32 %value
}
