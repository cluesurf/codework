def padRight($width):
  . + (" " * ([$width - length, 0] | max));

def round2:
  ((. * 100) | round) / 100;

"pi" as $label
| 3.14159 as $value
| (@text "\($label | padRight(6)) \($value | round2)") as $row
| $row
