// One grammar.js generates C, Rust, JavaScript, Python, Go, and Swift bindings.
module.exports = grammar({
  name: 'greet_multi',
  rules: {
    source_file: $ => $.greet_expr,
    greet_expr: $ => seq('greet', '(', field('name', $.string), ')'),
    string: $ => seq('"', /[^"]*/, '"'),
  },
});
