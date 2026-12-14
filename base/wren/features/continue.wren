var items = [3, -1, 4, -2, 5]
var sum = 0
for (item in items) {
  if (item < 0) continue
  sum = sum + item
}
System.print(sum)
