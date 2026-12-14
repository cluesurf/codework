@description('Triples an integer input and exports the helper')
@export()
func triple(x int) int => x * 3

@minValue(1)
@maxValue(100)
param input int = 4

output tripled int = triple(input)
output trace int[] = [triple(4), triple(7)]
