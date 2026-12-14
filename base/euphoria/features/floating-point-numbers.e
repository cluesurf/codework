include std/math.e

function circle_area(atom radius)
    return 3.141592653589793 * radius * radius
end function

atom area = circle_area(2.5)
atom inf = PINF
atom nan = PINF - PINF
printf(1, "Area=%.15f Inf=%d NaN!=NaN=%d\n", {
    area, inf > 1e300, nan != nan
})
