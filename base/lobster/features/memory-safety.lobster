// Compile-time lifetime analysis borrows parameters with zero GC
def sum_slice(nums: [int]) -> int:
    var total = 0
    for(nums) x:
        total += x
    return total

var values = [10, 20, 30]
let total = sum_slice(values)  // immutable borrow during call
values.push(40)                // owned mutation after borrow ends
assert total == 60 and values.length == 4
print(values)
