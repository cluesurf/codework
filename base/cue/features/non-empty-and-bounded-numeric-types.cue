// Numeric inequality bounds refine integer types directly inside the type lattice.
#Percentage: int & >=0 & <=100

#ScaleScore: {
	value: #Percentage
	score: value
}

validScore: (#ScaleScore & {value: 75}).score // 75
// Passing 120 violates <=100 and fails evaluation with a constraint error.
