// Uses Dafny's standard library `Std.Wrappers` (enable with `--standard-libraries`).
module PortParser {
  import opened Std.Wrappers

  function ParseDigits(text: string, acc: int): Result<int, string>
    decreases |text|
  {
    if |text| == 0 then Success(acc)
    else if '0' <= text[0] <= '9' then
      ParseDigits(text[1..], acc * 10 + (text[0] as int - '0' as int))
    else
      Failure("invalid port")
  }

  function ParsePort(text: string): Result<int, string>
  {
    if |text| == 0 then Failure("invalid port")
    else
      match ParseDigits(text, 0)
      case Failure(msg) => Failure(msg)
      case Success(port) =>
        if 1 <= port <= 65535 then Success(port)
        else Failure("out of range")
  }

  method Main() {
    print ParsePort("8080"), ", ", ParsePort("0"), ", ", ParsePort("abc"), "\n";
  }
}
