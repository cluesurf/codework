module.exports = grammar({
  name: 'KeyVal',
  rules: {
    TOP: $ => $.pair,
    pair: $ => seq(field('key', $.key), '=', field('value', $.value)),
    key: $ => /[A-Za-z_][A-Za-z0-9_]*/,
    value: $ => /[^\s]+/,
  },
});
