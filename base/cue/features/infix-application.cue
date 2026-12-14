// Binary operators such as &, ==, and && apply directly in infix position between operands.
#Divides: {
	divisor:  int & !=0
	dividend: int
	result:   mod(dividend, divisor) == 0
}

threeDividesTwelve: ({divisor: 3, dividend: 12} & #Divides).result // true
fiveDividesTwelve:  ({divisor: 5, dividend: 12} & #Divides).result // false
