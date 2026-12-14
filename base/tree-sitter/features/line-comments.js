// Doubles an integer value used for grammar precedence scaling.
function doubleValue(n) {
  return 2 * n; // Multiply input by 2
}

module.exports = grammar({
  name: 'commented',
  rules: {
    source_file: $ => repeat(choice($.comment, $.number)),
    comment: $ => token(seq('//', /.*/)),
    number: $ => prec(doubleValue(1), /\d+/),
  },
});
