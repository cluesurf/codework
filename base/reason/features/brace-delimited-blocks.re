let clamp = (value, low, high) => {
  if (value < low) {
    low;
  } else if (value > high) {
    high;
  } else {
    value;
  };
};

let () = {
  assert(clamp(15, 0, 10) == 10);
  assert(clamp(-3, 0, 10) == 0);
  assert(clamp(7, 0, 10) == 7);
  Printf.printf("%d, %d, %d\n", clamp(15, 0, 10), clamp(-3, 0, 10), clamp(7, 0, 10));
};
