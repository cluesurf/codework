let numbers = [1, 2, 3]
let doubled = ($numbers | each {|n| $n * 2 })
let total = ($doubled | math sum)

print $doubled
print $total
