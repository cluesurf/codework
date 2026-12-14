def read-at [numbers: list<int>, index: int]: nothing -> int {
  $numbers | get $index
}

let numbers = [10, 20, 30]
print (read-at $numbers 2)

let out_of_bounds = try {
  read-at $numbers 5
} catch {|error_record|
  $"bounds error: ($error_record.msg)"
}
print $out_of_bounds
