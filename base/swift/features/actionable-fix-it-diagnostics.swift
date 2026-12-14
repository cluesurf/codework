// swiftc emits exact source spans and machine-applicable Fix-It edits:
//   let count = 1; count += 1  -> change 'let' to 'var' to make it mutable
//   totalCout                  -> did you mean 'totalCount'?
var count = 1
count += 1
let totalCount = count * 10
print(totalCount)
