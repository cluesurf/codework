const makeAdder = step => value => value + step;
const addFive = makeAdder(5);
const result = addFive(7);

module.exports = grammar({
  name: 'adder',
  rules: {
    source_file: $ => prec(result, $.number),
    number: $ => /\d+/,
  },
});
