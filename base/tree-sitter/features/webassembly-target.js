// Compiled to WebAssembly via `tree-sitter build --wasm` -> tree-sitter-add_wasm.wasm.
module.exports = grammar({
  name: 'add_wasm',
  rules: {
    source_file: $ => $.add_call,
    add_call: $ => seq('add', '(', field('a', /\d+/), ',', field('b', /\d+/), ')'),
  },
});
