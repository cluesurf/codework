// Refinement constraints restrict int directly to non-zero divisors before division.
#NonZero: int & !=0

#Divide: {
	n:      int
	d:      #NonZero
	result: div(n, d)
}

quotient: (#Divide & {n: 20, d: 4}).result // 5
// (#Divide & {n: 20, d: 0}) fails statically against #NonZero (!=0).
