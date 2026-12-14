let () = {
  let isReady: bool = true;
  let hasError: bool = false;
  let canProceed = isReady && !hasError;
  let blocked = !isReady || hasError;
  let comparison = false || 3 > 5;
  /* Integers such as 1 cannot be used where bool is required (compile error). */
  assert(canProceed == true);
  assert(blocked == false);
  assert(comparison == false);
  Printf.printf("%b, %b, %b\n", canProceed, blocked, comparison);
};
