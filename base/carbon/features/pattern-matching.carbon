library "pattern_matching";

fn ClassifyScore(score: i32) -> String {
  match (score) {
    case 100 => {
      return "perfect";
    }
    case value: i32 => {
      if (value >= 80) {
        return "strong";
      } else if (value >= 60) {
        return "passing";
      }
      return "retry";
    }
  }
}

fn VerifyPatternMatching() -> (String, String, String, String) {
  return (ClassifyScore(100), ClassifyScore(88), ClassifyScore(65), ClassifyScore(42));
}
