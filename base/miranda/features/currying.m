|| Multi-argument functions in Miranda are curried by default
multiply :: num -> num -> num
multiply a b = a * b

double :: num -> num
double = multiply 2

result :: num
result = double 9
