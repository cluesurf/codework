primitive Parity
  fun parity(n: I64): String =>
    let label: String =
      if (n % 2) == 0 then
        "even"
      else
        "odd"
      end
    label

actor Main
  new create(env: Env) =>
    env.out.print(Parity.parity(4)) // even
    env.out.print(Parity.parity(7)) // odd
