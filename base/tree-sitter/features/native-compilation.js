// Compiled via `tree-sitter generate` + C compiler into a standalone native library/binary.
module.exports = grammar({
  name: 'hello_native',
  rules: {
    source_file: $ => $.greeting,
    greeting: $ => seq('Hello,', field('name', /[A-Za-z]+/), '!'),
  },
});
