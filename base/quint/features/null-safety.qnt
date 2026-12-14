module null_safety {
  type Option[a] = Some(a) | None

  pure def findCity(code: str): Option[str] =
    if (code == "BKY") Some("Berkeley") else None

  pure def cityOrUnknown(code: str): str =
    match findCity(code) {
      | Some(city) => city
      | None => "unknown"
    }

  run nullSafetyTest = {
    assert(cityOrUnknown("BKY") == "Berkeley" and cityOrUnknown("ZZZ") == "unknown")
  }
}
