datatype Result<T, E> = Ok(value: T) | Err(error: E) {
  predicate IsFailure() { Err? }
  function PropagateFailure<U>(): Result<U, E> requires IsFailure() { Err(error) }
  function Extract(): T requires !IsFailure() { value }
}

function ParsePort(raw: string): Result<int, string> {
  if raw == "8080" then Ok(8080)
  else if raw == "80" then Ok(80)
  else Err("invalid port")
}

function CheckPrivileged(port: int): Result<int, string> {
  if port < 1024 then Err("privileged port") else Ok(port)
}

method OpenPort(raw: string) returns (res: Result<int, string>) {
  var port :- ParsePort(raw);
  var allowed :- CheckPrivileged(port);
  return Ok(allowed);
}

method Main() {
  var ok := OpenPort("8080");
  var err := OpenPort("80");
  print ok, " | ", err, "\n";
}
