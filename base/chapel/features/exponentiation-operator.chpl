const tower = 2 ** 3 ** 2;   // Right-associative: 2 ** (3 ** 2) == 512
const negated = -2 ** 2;     // Unary minus binds looser than **: -(2 ** 2) == -4
const power = 3 ** 4;

assert(tower == 512 && negated == -4 && power == 81);
writeln("tower=", tower, " negated=", negated, " power=", power);
