primitive Digits
  fun count_digits(n: U64): U64 =>
    var remaining: U64 = n
    var digits: U64 = 0
    repeat
      digits = digits + 1
      remaining = remaining / 10
    until remaining == 0 end
    digits

actor Main
  new create(env: Env) =>
    env.out.print(Digits.count_digits(0).string())    // 1
    env.out.print(Digits.count_digits(4096).string()) // 4
