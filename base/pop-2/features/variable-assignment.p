comment POP-2 assigns values left-to-right with the arrow operator;
function final_score;
  vars score;
  10 -> score;
  score + 15 -> score;
  40 -> score;
  score
end;

final_score() =>
