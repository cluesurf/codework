module rec Even: {
  let is_even: int => bool;
} = {
  let is_even = n => n == 0 ? true : Odd.is_odd(n - 1);
}
and Odd: {
  let is_odd: int => bool;
} = {
  let is_odd = n => n == 0 ? false : Even.is_even(n - 1);
};

let () = {
  assert(Even.is_even(4) == true);
  assert(Odd.is_odd(4) == false);
  assert(Odd.is_odd(7) == true);
  Printf.printf("%b, %b, %b\n", Even.is_even(4), Odd.is_odd(4), Odd.is_odd(7));
};
