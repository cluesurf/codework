// Compiled parser exports direct C symbol `tree_sitter_math()` callable with zero FFI wrappers.
module.exports = grammar({
  name: 'math_ffi',
  rules: {
    source_file: $ => $.hypot_call,
    hypot_call: $ => seq('hypot', '(', field('x', /\d+\.\d+/), ',', field('y', /\d+\.\d+/), ')'),
  },
});
