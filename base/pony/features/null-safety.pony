primitive Cities
  fun find_city(code: String): (String | None) =>
    if code == "BKY" then
      "Berkeley"
    else
      None
    end

  fun city_or_unknown(code: String): String =>
    match find_city(code)
    | let city: String => city
    | None => "unknown"
    end

actor Main
  new create(env: Env) =>
    env.out.print(Cities.city_or_unknown("BKY")) // Berkeley
    env.out.print(Cities.city_or_unknown("ZZZ")) // unknown
