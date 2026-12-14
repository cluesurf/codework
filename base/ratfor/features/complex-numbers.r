program complexDemo
complex first, second, csum, cprod
real mag
first = (3.0, 4.0)
second = (1.0, -2.0)
csum = first + second
cprod = first * second
mag = cabs(first)
write(*, *) csum, cprod, mag
end
