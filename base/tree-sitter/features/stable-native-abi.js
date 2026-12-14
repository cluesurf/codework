// Generated TSLanguage follows Tree-sitter's versioned native C ABI across releases.
module.exports = grammar({
  name: 'color_abi',
  rules: {
    source_file: $ => choice($.color_struct, $.luminance_call),
    color_struct: $ => seq('Color', '{', 'red:', /\d+/, ',', 'green:', /\d+/, ',', 'blue:', /\d+/, '}'),
    luminance_call: $ => seq('luminance', '(', $.color_struct, ')'),
  },
});
