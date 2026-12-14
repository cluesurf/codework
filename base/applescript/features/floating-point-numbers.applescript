on circleArea(radius)
    return 3.141592653589793 * radius * radius
end circleArea

set area to circleArea(2.5)
try
    set infVal to 1.0 / 0.0
on error
    set infVal to "division-by-zero error"
end try
return {area, infVal}
