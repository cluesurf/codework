def fibonacci:
  [0, 1] | recurse([.[1], .[0] + .[1]]) | .[0];

[limit(6; fibonacci)]
