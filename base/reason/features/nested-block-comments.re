let activeValue = () => {
  /* Outer block comment wrapping a disabled candidate:
     /* Inner disabled expression: 100 + 200 */
     Only the final expression below is compiled. */
  42;
};

let () = {
  assert(activeValue() == 42);
  Printf.printf("%d\n", activeValue());
};
