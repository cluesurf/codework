export const rightAssociative: number = 2 ** 3 ** 2;
export const threeToFourth: number = 3 ** 4;
// ArkTS requires explicit parentheses when combining unary minus with `**` (`-2 ** 2` is a syntax error).
export const negatedSquare: number = -(2 ** 2);
export const squaredNegative: number = (-2) ** 2;

console.log(rightAssociative, threeToFourth, negatedSquare, squaredNegative);
