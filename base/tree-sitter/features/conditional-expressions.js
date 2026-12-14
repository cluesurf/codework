const temp = 22;
const tier = temp >= 30 ? 'hot' : temp >= 15 ? 'mild' : 'cold';

module.exports = grammar({
  name: 'weather',
  rules: {
    source_file: $ => $.tier,
    tier: $ => choice('hot', 'mild', 'cold', tier),
  },
});
