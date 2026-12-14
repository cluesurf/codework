function sumPair (a, b : int) : int
    var left : int := a + 1
    var right : int := b + 1
    result left + right
end sumPair

% Semicolons are optional and omitted on separate lines
put sumPair (4, 9)
