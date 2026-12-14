DECLARE (MASK_A, MASK_B, R_AND, R_OR, R_XOR, R_NOT) FIXED;
MASK_A = "(1)1100";
MASK_B = "(1)1010";
R_AND = MASK_A & MASK_B;
R_OR = MASK_A | MASK_B;
R_XOR = (MASK_A & ~MASK_B) | (~MASK_A & MASK_B);
R_NOT = ~MASK_A & "(1)1111";
OUTPUT = R_AND || ', ' || R_OR || ', ' || R_XOR || ', ' || R_NOT;
EOF
