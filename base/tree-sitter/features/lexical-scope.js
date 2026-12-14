const base = 10;
const addBase = x => x + base;

function runCaller() {
  const base = 100;
  return addBase(5);
}

module.exports = grammar({
  name: 'lexical_scope',
  rules: {
    source_file: $ => prec(runCaller(), $.number),
    number: $ => /\d+/,
  },
});
