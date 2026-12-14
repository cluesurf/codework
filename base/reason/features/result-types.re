let parsePort = text =>
  switch (int_of_string_opt(text)) {
  | None => Error("invalid port")
  | Some(port) when port >= 1 && port <= 65535 => Ok(port)
  | Some(_) => Error("out of range")
  };

let () = {
  assert(parsePort("8080") == Ok(8080));
  assert(parsePort("0") == Error("out of range"));
  assert(parsePort("abc") == Error("invalid port"));
  switch (parsePort("8080")) {
  | Ok(port) => Printf.printf("Ok(%d)\n", port)
  | Error(message) => Printf.printf("Error(%s)\n", message)
  };
};
