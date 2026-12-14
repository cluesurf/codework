fun load-raw(flag):
  if flag: 21 else: "bad" end
end

fun double-count(n :: Number) -> Number:
  n * 2
end

check:
  double-count(load-raw(true)) is 42
  double-count(load-raw(false)) raises "Number"
end
