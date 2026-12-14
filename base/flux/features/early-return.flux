import "array"

firstEven = (nums) => {
    evens = array.filter(arr: nums, fn: (x) => x % 2 == 0)
    return if length(arr: evens) > 0 then evens[0] else -1
}

array.from(rows: [
    { found: firstEven(nums: [3, 7, 4, 8, 10]) },
    { missing: firstEven(nums: [1, 3, 5]) },
]) |> yield(name: "first_even")
