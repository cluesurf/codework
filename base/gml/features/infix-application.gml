function divides(a, b) {
    return (b mod a) == 0;
}

var by_infix_mod = (12 mod 3) == 0;
var by_function = divides(3, 12);
