@minValue(0)
@maxValue(100)
type Percentage = int

func scaleScore(p Percentage) int => p * 10

param score Percentage = 85
output scaled int = scaleScore(score)
