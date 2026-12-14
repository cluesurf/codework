--!strict
type Iterator<T> = () -> T?

local function filter<T>(source: Iterator<T>, predicate: (T) -> boolean): Iterator<T>
  return function(): T?
    for value in source do
      if predicate(value) then return value end
    end
    return nil
  end
end

local function map<A, B>(source: Iterator<A>, transform: (A) -> B): Iterator<B>
  return function(): B?
    local value = source()
    return if value ~= nil then transform(value) else nil
  end
end

local function oddSquareSum(numbers: { number }): number
  local index = 0
  local function source(): number? index += 1; return numbers[index] end
  local odds = filter(source, function(n: number) return n % 2 == 1 end)
  local squares = map(odds, function(n: number) return n * n end)
  local total = 0
  for value in squares do total += value end
  return total
end

print(oddSquareSum({ 1, 2, 3, 4, 5 }))
