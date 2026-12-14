module Grading {
  fun classifyScore (score : Number) : String {
    case score {
      100 => "perfect"
      =>
        if (score >= 80 && score <= 99) {
          "strong"
        } else if (score >= 60 && score <= 79) {
          "passing"
        } else {
          "retry"
        }
    }
  }
}
