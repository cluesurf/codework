var base : int := 10

function addBase (x : int) : int
    result x + base
end addBase

function callFromShadowedScope : int
    var base : int := 100
    result addBase (5)
end callFromShadowedScope

put callFromShadowedScope
