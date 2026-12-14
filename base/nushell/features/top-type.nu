def describe-any [value: any]: nothing -> string {
  match ($value | describe) {
    "int" => ($value | into string)
    "string" => $value
    "bool" => ($value | into string)
    _ => ($value | into string)
  }
}

print (describe-any 42)
print (describe-any "ok")
print (describe-any true)
