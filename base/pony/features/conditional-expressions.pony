primitive Climate
  fun classify(temp: I64): String =>
    let tier: String =
      if temp >= 30 then
        "hot"
      elseif temp >= 15 then
        "mild"
      else
        "cold"
      end
    tier

actor Main
  new create(env: Env) =>
    env.out.print(Climate.classify(32)) // hot
    env.out.print(Climate.classify(20)) // mild
    env.out.print(Climate.classify(5))  // cold
