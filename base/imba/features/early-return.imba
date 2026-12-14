def first_even nums
	for n of nums
		return n if n % 2 == 0
	-1

console.log(first_even([3, 7, 4, 8]), first_even([1, 5, 9]))
