include either

fun parse-positive(text :: String) -> Number:
  n = string-to-number(text).or-else(0)
  if n <= 0:
    raise("non-positive input")
  else:
    n
  end
end

fun parse-or-zero(text :: String) -> Number:
  cases (Either) run-task(lam(): parse-positive(text) end):
    | left(v) => v
    | right(_) => 0
  end
where:
  parse-or-zero("-4") is 0
  parse-or-zero("12") is 12
end
