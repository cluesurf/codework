// Transpiled via `tree-sitter generate` from grammar.js into readable C in src/parser.c.
module.exports = grammar({
  name: 'greet_transpile',
  rules: {
    source_file: $ => $.fn_decl,
    fn_decl: $ => seq('greet', '(', field('param', 'name'), ':', 'string', ')', ':', 'string', '=>', $.string),
    string: $ => '"Hello, Ada!"',
  },
});
