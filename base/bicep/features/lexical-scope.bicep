func outerBase() int => 10

func addBase(x int) int => x + outerBase()

func caller(base int) int => addBase(5)

output result int = caller(100)
