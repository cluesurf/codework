type MixedItem is (I64 | String)

primitive TypeFilter
  fun filter_by_type[T: Any val](items: Array[MixedItem] box): Array[T] =>
    let matched = Array[T]
    for item in items.values() do
      match item
      | let value: T => matched.push(value)
      end
    end
    matched

actor Main
  new create(env: Env) =>
    let mixed = [as MixedItem: I64(1); "red"; I64(2); "blue"]
    let strings = TypeFilter.filter_by_type[String](mixed)
    let numbers = TypeFilter.filter_by_type[I64](mixed)
    env.out.print(strings.size().string() + ", " + numbers.size().string()) // 2, 2
