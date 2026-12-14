let
  parsePositive =
    text:
    let
      n = builtins.fromJSON text;
    in
    if n <= 0 then
      throw "expected positive integer, got ${text}"
    else
      n;
  safePositive =
    text:
    let
      attempt = builtins.tryEval (parsePositive text);
    in
    if attempt.success then attempt.value else 0;
in
assert safePositive "12" == 12;
assert safePositive "-4" == 0;
{
  inherit safePositive;
  valid = safePositive "12";
  fallback = safePositive "-4";
}
