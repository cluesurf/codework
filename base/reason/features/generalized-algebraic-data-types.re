type expr(_) =
  | IntLit(int): expr(int)
  | BoolLit(bool): expr(bool)
  | Add(expr(int), expr(int)): expr(int);

let rec eval: type a. expr(a) => a =
  expression =>
    switch (expression) {
    | IntLit(n) => n
    | BoolLit(b) => b
    | Add(left, right) => eval(left) + eval(right)
    };

let () = {
  let sum = eval(Add(IntLit(2), IntLit(5)));
  let flag = eval(BoolLit(true));
  assert(sum == 7);
  assert(flag == true);
  Printf.printf("%d, %b\n", sum, flag);
};
