def naturals:
  1 | recurse(. + 1);

[limit(4; naturals | select(. % 2 == 0))]
