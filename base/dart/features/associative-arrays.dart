int? lookupUpdatedScore(String player) {
  final scores = <String, int>{
    'ada': 95,
    'lin': 88,
    'sam': 91,
  };
  scores['lin'] = 92;
  return scores[player];
}

void main() {
  print(lookupUpdatedScore('lin'));
  print(lookupUpdatedScore('ada'));
}
