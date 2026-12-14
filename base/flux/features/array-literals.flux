import "array"

primes = [2, 3, 5, 7, 11]
count = length(arr: primes)

array.from(rows: [
    { count: count, first: primes[0], last: primes[count - 1] },
]) |> yield(name: "primes")
