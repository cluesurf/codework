LET $sum = 0.1dec + 0.2dec;
LET $total = 19.99dec * 3dec;

RETURN {
  exact_match: $sum == 0.3dec,
  sum: $sum,
  total: $total,
};
