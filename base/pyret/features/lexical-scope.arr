base = 10

fun add-base(x :: Number) -> Number:
  x + base
end

fun caller() -> Number:
  shadow base = 100
  add-base(5)
where:
  caller() is 15
end
