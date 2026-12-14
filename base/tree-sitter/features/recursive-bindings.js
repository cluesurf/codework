const factorial = n => (n <= 1 ? 1 : n * factorial(n - 1));
const fiveFactorial = factorial(5);

module.exports = grammar({
  name: 'recursive_expr',
  rules: {
    source_file: $ => prec(fiveFactorial, $.expr),
    expr: $ => choice($.number, seq('(', $.expr, ')')),
    number: $ => /\d+/,
  },
});
