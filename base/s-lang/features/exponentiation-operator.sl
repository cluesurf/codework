% ^ is S-Lang's right-associative exponentiation operator with higher precedence than unary minus
variable tower = 2 ^ 3 ^ 2;
variable neg_pow = -2 ^ 2;
variable paren_pow = (-2) ^ 2;
variable simple = 3 ^ 4;

vmessage("2^3^2=%g  -2^2=%g  (-2)^2=%g  3^4=%g", tower, neg_pow, paren_pow, simple);
