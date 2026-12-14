def parityLabel:
  (if . % 2 == 0 then "even" else "odd" end) as $label
  | $label;

[4, 7] | map(parityLabel)
