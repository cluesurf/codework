const applyTwice = (fn, value) => fn(fn(value));
const sepBy = (rule, separator) => seq(rule, repeat(seq(separator, rule)));
const total = applyTwice(x => x + 3, 4);

module.exports = grammar({
  name: 'higher_order',
  rules: {
    source_file: $ => prec(total, sepBy($.number, ',')),
    number: $ => /\d+/,
  },
});
