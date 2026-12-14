double precision function circleArea(radius)
double precision radius
return(3.141592653589793d0 * radius * radius)
end

program floatDemo
double precision circleArea, zero, infVal, nanVal
zero = 0.0d0
infVal = 1.0d0 / zero
nanVal = zero / zero
write(*, *) circleArea(2.5d0), infVal, nanVal != nanVal
end
