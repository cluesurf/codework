primitive Doubler
  fun sum_doubled(): I64 =>
    let numbers = [as I64: 1; 2; 3]
    let doubled = Array[I64]
    for n in numbers.values() do
      doubled.push(n * 2)
    end
    var total = I64(0)
    for value in doubled.values() do
      total = total + value
    end
    total

actor Main
  new create(env: Env) =>
    env.out.print(Doubler.sum_doubled().string()) // 12
