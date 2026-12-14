module.exports = grammar({
  name: 'sexp',

  word: $ => $.identifier,

  extras: $ => [
    /[ \t\r\n]/,
    $.comment,
  ],

  rules: {
    program: $ => $._expression,

    _expression: $ => choice(
      $.number,
      $.identifier,
      $.neg_expression,
      $.binary_expression,
      $.let_expression,
      $.call_expression,
    ),

    neg_expression: $ => seq(
      '(',
      'neg',
      field('operand', $._expression),
      ')',
    ),

    binary_expression: $ => seq(
      '(',
      field('operator', $.binary_operator),
      field('left', $._expression),
      field('right', $._expression),
      ')',
    ),

    let_expression: $ => seq(
      '(',
      'let',
      field('name', $.identifier),
      field('value', $._expression),
      field('body', $._expression),
      ')',
    ),

    call_expression: $ => seq(
      '(',
      'call',
      field('callee', $.identifier),
      repeat1(field('argument', $._expression)),
      ')',
    ),

    binary_operator: $ => choice('+', '-', '*', '/'),

    number: $ => token(/-?[0-9]+(\.[0-9]+)?/),

    identifier: $ => /[A-Za-z_][A-Za-z0-9_]*/,

    comment: $ => token(seq('#', /[^\r\n]*/)),
  },
});
