let slot = 10;
const numericSum = slot + 5;
slot = 'ten';
const textLength = slot.length;

module.exports = grammar({
  name: 'dynamic_slot',
  rules: {
    source_file: $ => prec(numericSum + textLength, choice($.number, $.word)),
    number: $ => /\d+/,
    word: $ => /[a-z]+/,
  },
});
