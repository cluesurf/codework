cell classifyScore(score: Int) -> String
  match score
    100 -> return "perfect"
    80..99 -> return "strong"
    60..79 -> return "passing"
    _ -> return "retry"
  end
end

cell main() -> list[String]
  return [classifyScore(100), classifyScore(88), classifyScore(65), classifyScore(42)]
end
