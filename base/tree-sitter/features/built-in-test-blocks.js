// Run corpus tests beside this grammar via: tree-sitter test
const add = (a, b) => a + b;
if (add(2, 3) !== 5) {
  throw new Error('add(2, 3) must equal 5');
}

module.exports = grammar({
  name: 'add_test',
  rules: {
    source_file: $ => $.add_expr,
    add_expr: $ => seq(field('left', /\d+/), '+', field('right', /\d+/)),
  },
});
