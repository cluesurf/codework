xquery version "3.1";

declare function local:safe-divides(
  $divisor as xs:integer,
  $dividend as xs:integer
) as xs:boolean {
  if ($divisor ne 0) then
    ($dividend mod $divisor eq 0)
  else
    false()
};

declare function local:probe-error() as xs:boolean {
  error(xs:QName("local:evaluated"), "right operand must stay unevaluated")
};

(
  local:safe-divides(0, 10),
  local:safe-divides(5, 10),
  if (true()) then true() else local:probe-error()
)
