xquery version "3.1";

declare function local:clamp(
  $value as xs:integer,
  $low as xs:integer,
  $high as xs:integer
) as xs:integer {
  if ($value < $low) then
    element bound { $low } => xs:integer()
  else if ($value > $high) then
    element bound { $high } => xs:integer()
  else
    element bound { $value } => xs:integer()
};

(
  local:clamp(15, 0, 10),
  local:clamp(-3, 0, 10),
  local:clamp(7, 0, 10)
)
