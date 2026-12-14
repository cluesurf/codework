function classifyScore(score) {
  switch (true) {
    case score === 100: return 'perfect';
    case score >= 80 && score <= 99: return 'strong';
    case score >= 60 && score <= 79: return 'passing';
    default: return 'retry';
  }
}

module.exports = grammar({
  name: 'scores',
  rules: {
    source_file: $ => choice(classifyScore(100), classifyScore(88), classifyScore(65), classifyScore(42)),
  },
});
