// Paired with tree-sitter.json (`"name": "hello-demo"`) and built with `tree-sitter generate`.
module.exports = grammar({
  name: 'hello_demo',
  rules: {
    source_file: $ => $.package_header,
    package_header: $ => seq('package', '"hello-demo"'),
  },
});
