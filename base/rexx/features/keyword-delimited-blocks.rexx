/* REXX delimits compound blocks with DO and END keywords */
say classify_sign(5)
say classify_sign(-2)
say classify_sign(0)
exit 0

classify_sign: procedure
  parse arg value
  if value > 0 then do
    label = "positive"
  end
  else if value < 0 then do
    label = "negative"
  end
  else do
    label = "zero"
  end
  return label
