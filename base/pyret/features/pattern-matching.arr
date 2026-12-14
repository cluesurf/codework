fun classify-score(score :: Number) -> String:
  ask:
    | score == 100 then: "perfect"
    | (score >= 80) and (score <= 99) then: "strong"
    | (score >= 60) and (score <= 79) then: "passing"
    | otherwise: "retry"
  end
where:
  classify-score(100) is "perfect"
  classify-score(88) is "strong"
  classify-score(65) is "passing"
  classify-score(42) is "retry"
end
