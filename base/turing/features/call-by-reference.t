procedure swapValues (var left, right : int)
    var saved : int := left
    left := right
    right := saved
end swapValues

var alpha : int := 10
var beta : int := 25
swapValues (alpha, beta)
put "alpha=", alpha, " beta=", beta
