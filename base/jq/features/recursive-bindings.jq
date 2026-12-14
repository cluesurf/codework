def factorial:
  if . <= 1 then 1
  else . * ((. - 1) | factorial)
  end;

5 | factorial
