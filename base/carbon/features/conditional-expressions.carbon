library "conditional_expressions";

fn Classify(temperature: i32) -> String {
  let tier: String =
      if temperature >= 30 then "hot"
      else if temperature >= 15 then "mild"
      else "cold";
  return tier;
}

fn VerifyConditionalExpression() -> (String, String, String) {
  return (Classify(32), Classify(20), Classify(5));
}
