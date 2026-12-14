primitive Calendar
  fun is_weekend(day: String): Bool =>
    match day
    | "Sat"
    | "Sun" => true
    else
      false
    end

actor Main
  new create(env: Env) =>
    env.out.print(Calendar.is_weekend("Sat").string()) // true
    env.out.print(Calendar.is_weekend("Sun").string()) // true
    env.out.print(Calendar.is_weekend("Mon").string()) // false
