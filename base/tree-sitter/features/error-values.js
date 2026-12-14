function evaluateFormula(divisor) {
  const quotient = divisor === 0 ? '#DIV/0!' : 10 / divisor;
  return typeof quotient === 'string' ? quotient : quotient + 5;
}

module.exports = grammar({
  name: 'formula_error',
  rules: {
    source_file: $ => choice(token(String(evaluateFormula(5))), token(evaluateFormula(0))),
  },
});
