GET "libhdr"

LET isqrt(n) = VALOF {
    LET r = 0
    WHILE (r + 1) * (r + 1) <= n DO r := r + 1
    RESULTIS r
}

LET hypotenuse(width, height) = VALOF {
    LET square(value) = value * value
    RESULTIS isqrt(square(width) + square(height))
}

LET start() = VALOF {
    writef("%n*n", hypotenuse(3, 4))
    RESULTIS 0
}
