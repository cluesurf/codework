module DocumentationComments

||| Double an integer value.
||| @ value the integer to multiply by two
export
double : (value : Int) -> Int
double value = value * 2

result : Int
result = double 6
