const colors = [
  'red',
  'green',
  'blue',
];

function joinTwo(
  first,
  second,
) {
  return `${first}-${second}`;
}

module.exports = grammar({
  name: 'palette',
  rules: {
    source_file: $ => choice(...colors, joinTwo('red', 'blue')),
  },
});
