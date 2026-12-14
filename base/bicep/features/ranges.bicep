var stepped = [for i in range(0, 5): 2 + i * 2]
var total = reduce(stepped, 0, (acc, n) => acc + n)

output progression int[] = stepped
output sum int = total
