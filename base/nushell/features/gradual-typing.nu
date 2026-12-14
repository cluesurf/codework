# Untyped helper returning dynamically typed values
def load-raw [flag: bool] {
  if $flag { 21 } else { "bad" }
}

# Statically annotated boundary expecting an integer
def double-count [n: int]: nothing -> int {
  $n * 2
}

print (double-count (load-raw true))

let outcome = try {
  double-count (load-raw false)
} catch {|error_record|
  $"contract error: ($error_record.msg)"
}
print $outcome
