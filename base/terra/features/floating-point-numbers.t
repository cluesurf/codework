terra circleArea(radius : double) : double
    return 3.141592653589793 * radius * radius
end

terra checkSpecials() : {double, double, bool}
    var inf = 1.0 / 0.0
    var nan = 0.0 / 0.0
    return circleArea(2.5), inf, nan ~= nan
end

print(checkSpecials())
