def format-id [id: oneof<int, string>]: nothing -> string {
  match ($id | describe) {
    "int" => $"#($id)"
    "string" => $"@($id)"
    _ => ($id | into string)
  }
}

print (format-id 42)
print (format-id "ada")
