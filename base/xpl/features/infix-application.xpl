/* Infix MOD operator used to check divisibility between 3 and 12 */
DIVIDES: PROCEDURE (A, B) BIT(1);
  DECLARE (A, B) FIXED;
  RETURN (B MOD A) = 0;
END DIVIDES;

DECLARE IS_DIVISOR BIT(1);
IS_DIVISOR = (12 MOD 3) = 0;
OUTPUT = IS_DIVISOR || ', ' || DIVIDES(3, 12);
EOF
