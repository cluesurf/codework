type account =
  | Account(int);

type customer =
  | Customer(int);

let closeAccount = (Account(id): account) => "closed-" ++ string_of_int(id);

/* Passing `Customer(1)` to `closeAccount` is a compile-time type error. */
let () = {
  let status = closeAccount(Account(1));
  assert(status == "closed-1");
  print_endline(status);
};
