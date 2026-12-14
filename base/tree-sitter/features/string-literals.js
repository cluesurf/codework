const greeting = "Hello, \"world\"\n";
const endsWithNewline = greeting.endsWith("\n");

module.exports = grammar({
  name: 'strings',
  rules: {
    source_file: $ => $.string,
    string: $ => seq('"', repeat(choice(/[^"\\]+/, $.escape_sequence)), '"'),
    escape_sequence: $ => token.immediate(/\\["\\nrt]/),
    valid_marker: $ => token(String(endsWithNewline)),
  },
});
