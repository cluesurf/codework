type Option(a) = None | Some(a)

findCity : (Text) ->{} Option(Text)
findCity(code) = match code {
  | "BKY" -> Some("Berkeley")
  | _ -> None
}

resolve(opt, fallback) = match opt {
  | Some(city) -> city
  | None -> fallback
}

found = resolve(findCity("BKY"), "unknown")
missing = resolve(findCity("ZZZ"), "unknown")
