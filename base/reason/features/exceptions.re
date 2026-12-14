exception NonPositive(int);

let parsePositive = text => {
  let value = int_of_string(text);
  if (value <= 0) {
    raise(NonPositive(value));
  } else {
    value;
  };
};

let safePositive = text =>
  try (parsePositive(text)) {
  | NonPositive(_)
  | Failure(_) => 0
  };

let () = {
  assert(safePositive("12") == 12);
  assert(safePositive("-4") == 0);
  Printf.printf("%d, %d\n", safePositive("12"), safePositive("-4"));
};
