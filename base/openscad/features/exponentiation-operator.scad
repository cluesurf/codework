// Right-associative ^ power operator and unary minus precedence
right_assoc = 2 ^ 3 ^ 2;  // 2 ^ (3 ^ 2) = 512
neg_power = -2 ^ 2;       // -(2 ^ 2) = -4

echo(right_assoc, neg_power); // ECHO: 512, -4
