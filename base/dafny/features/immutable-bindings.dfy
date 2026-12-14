const Port: int := 8080

function NextPort(): int
{
  var basePort := Port;
  var nextPort := basePort + 1;
  // Reassigning Port or a function let-binding is rejected at compile time.
  nextPort
}

method Main() {
  var next := NextPort();
  assert next == 8081;
  print next, "\n";
}
