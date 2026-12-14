cell classifySign(n: Int) -> String
  if n > 0
    return "positive"
  else if n < 0
    return "negative"
  else
    return "zero"
  end
end
