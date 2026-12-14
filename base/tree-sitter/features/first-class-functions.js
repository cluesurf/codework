const addOne = x => x + 1;
const square = x => x * x;
const pipeline = [addOne, square];
const finalValue = pipeline.reduce((acc, fn) => fn(acc), 3);

module.exports = grammar({
  name: 'first_class',
  rules: {
    source_file: $ => prec(finalValue, $.number),
    number: $ => /\d+/,
  },
});
