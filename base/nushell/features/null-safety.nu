def find-city [code: string]: nothing -> oneof<string, nothing> {
  match $code {
    "BKY" => "Berkeley"
    _ => null
  }
}

def city-or-unknown [code: string]: nothing -> string {
  find-city $code | default "unknown"
}

print (city-or-unknown "BKY")
print (city-or-unknown "ZZZ")
