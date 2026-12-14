fun classify-sign(n :: Number) -> String:
  if n > 0:
    "positive"
  else if n < 0:
    "negative"
  else:
    "zero"
  end
where:
  classify-sign(5) is "positive"
  classify-sign(-2) is "negative"
  classify-sign(0) is "zero"
end
