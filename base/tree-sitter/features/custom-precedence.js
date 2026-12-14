module.exports = grammar({
  name: 'custom_prec',
  rules: {
    source_file: $ => $.expr,
    expr: $ => choice(
      $.number,
      prec.left(1, seq(field('left', $.expr), '+', field('right', $.expr))),
      prec.left(2, seq(field('left', $.expr), '+++', field('right', $.expr))),
    ),
    number: $ => /\d+/,
  },
});
