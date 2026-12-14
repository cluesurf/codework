# Doubles the input integer and prints the result
function double_value --argument-names n
    math "$n * 2" # multiply input by 2
end

double_value 21
