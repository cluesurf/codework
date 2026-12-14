var tower : int := 2 ** (3 ** 2)
var leftAssoc : int := 2 ** 3 ** 2
var negated : int := -2 ** 2
% Turing ** is left-associative (2**3)**2 = 64; unary minus applies after **
put "2 ** (3 ** 2) = ", tower
put "2 ** 3 ** 2 = ", leftAssoc
put "-2 ** 2 = ", negated
