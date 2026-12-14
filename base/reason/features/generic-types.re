let firstOrDefault = (items: list('a), fallback: 'a): 'a =>
  switch (items) {
  | [head, ..._] => head
  | [] => fallback
  };

let () = {
  let firstNumber = firstOrDefault([10, 20], 0);
  let firstWord = firstOrDefault([], "none");
  assert(firstNumber == 10);
  assert(firstWord == "none");
  Printf.printf("%d, %s\n", firstNumber, firstWord);
};
