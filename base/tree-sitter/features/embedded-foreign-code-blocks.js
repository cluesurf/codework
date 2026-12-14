// External C scanner (src/scanner.c) implements fast native token scanning for addFast.
module.exports = grammar({
  name: 'foreign_block',
  externals: $ => [$.add_fast_body],
  rules: {
    source_file: $ => $.add_fast_decl,
    add_fast_decl: $ => seq('addFast', '(', $.identifier, ',', $.identifier, ')', $.add_fast_body),
    identifier: $ => /[a-zA-Z_][a-zA-Z0-9_]*/,
  },
});
