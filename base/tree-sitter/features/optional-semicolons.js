function sumPair(a, b) {
  const left = a + 1
  const right = b + 1
  return left + right
}

module.exports = grammar({
  name: 'pair_sum',
  rules: {
    source_file: $ => repeat($.number),
    number: $ => prec(sumPair(1, 2), /\d+/),
  },
})
