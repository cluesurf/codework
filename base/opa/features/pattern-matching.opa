function string classifyScore(int score) {
  match ((score == 100, score >= 80, score >= 60)) {
    case (true, _, _): "perfect"
    case (_, true, _): "strong"
    case (_, _, true): "passing"
    default: "retry"
  }
}

println(classifyScore(100));
println(classifyScore(88));
println(classifyScore(65));
println(classifyScore(42));
