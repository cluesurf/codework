/ K emulates exhaustive score matching via multi-branch conditional $[cond;then;else]
/ (or vectorized threshold indexing: +/score>=60 80 100).
classifyScore:{[score]
  $[score=100; "perfect";
    (score>=80)&score<=99; "strong";
    (score>=60)&score<=79; "passing";
    "retry"]}

classifyScore'100 88 65 42   / ("perfect";"strong";"passing";"retry")
