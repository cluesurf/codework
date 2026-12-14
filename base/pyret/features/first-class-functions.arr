fun add-one(x :: Number) -> Number: x + 1 end
fun square(x :: Number) -> Number: x * x end

ops = [list: add-one, square]
result = for fold(acc from 3, op from ops):
  op(acc)
end

check:
  result is 16
end
