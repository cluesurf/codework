type Percentage : 0 .. 100

function scaleScore (p : Percentage) : int
    result p * 2
end scaleScore

var valid : Percentage := 85
put scaleScore (valid)
