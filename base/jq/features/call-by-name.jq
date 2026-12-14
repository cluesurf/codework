# Non-sigil filter arguments are call-by-name and re-evaluate on each reference.
def repeatTwice(valueExpression):
  (valueExpression) as $first
  | ($first | valueExpression) as $second
  | $first + $second;

def nextTick:
  . + 1;

0 | repeatTwice(nextTick)
