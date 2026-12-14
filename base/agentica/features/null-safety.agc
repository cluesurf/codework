def find_city(code: String) -> Optional[String]
  if code == "BKY"
    return some("Berkeley")
  end
  none
end

def resolve_city(code: String) -> String
  case find_city(code)
  some(city) -> city
  none -> "unknown"
  end
end

def main() -> Void
  puts(resolve_city("BKY"))
  puts(resolve_city("ZZZ"))
end
