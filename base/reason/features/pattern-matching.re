let classifyScore = score =>
  switch (score) {
  | 100 => "perfect"
  | value when value >= 80 && value <= 99 => "strong"
  | value when value >= 60 && value <= 79 => "passing"
  | _ => "retry"
  };

let () = {
  assert(classifyScore(100) == "perfect");
  assert(classifyScore(88) == "strong");
  assert(classifyScore(65) == "passing");
  assert(classifyScore(42) == "retry");
  List.iter(
    score => Printf.printf("%d -> %s\n", score, classifyScore(score)),
    [100, 88, 65, 42],
  );
};
