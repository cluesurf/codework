datatype Result<T, E> = Ok(value: T) | Err(error: E)

// Pure functions carry no heap-write, I/O, or failure-propagation effects.
function AddExact(a: int, b: int): int
{
  a + b
}

// Explicit failure effect declared in the return signature.
function DivideSafe(a: int, b: int): Result<int, string>
{
  if b == 0 then Err("division by zero") else Ok(a / b)
}

method Main() {
  var q := DivideSafe(10, 2);
  var s := AddExact(3, 4);
  assert q == Ok(5) && s == 7;
  print q, ", ", s, "\n";
}
