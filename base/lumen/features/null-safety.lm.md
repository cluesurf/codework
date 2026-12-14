cell findCity(code: String) -> String?
  if code == "BKY"
    return "Berkeley"
  end
  return null
end

cell main() -> (String, String)
  let known = findCity("BKY") ?? "unknown"
  let missing = findCity("ZZZ") ?? "unknown"
  return (known, missing)
end
