datatype Result<T, E> = Ok(value: T) | Err(error: E) {
  predicate IsFailure() { Err? }
  function PropagateFailure<U>(): Result<U, E> requires IsFailure() { Err(error) }
  function Extract(): T requires !IsFailure() { value }
}

function ParsePort(raw: string): Result<int, string> {
  if raw == "8000" then Ok(8000)
  else if raw == "80" then Ok(80)
  else Err("invalid port")
}

method SumPorts(firstRaw: string, secondRaw: string) returns (res: Result<int, string>) {
  var first :- ParsePort(firstRaw);
  var second :- ParsePort(secondRaw);
  return Ok(first + second);
}

method Main() {
  var ok := SumPorts("8000", "80");
  var fail := SumPorts("bad", "80");
  print ok, " | ", fail, "\n";
}
