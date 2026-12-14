xquery version "3.1";

declare function local:floor-div(
  $dividend as xs:integer,
  $divisor as xs:integer
) as xs:integer {
  xs:integer(floor($dividend div $divisor))
};

map {
  "positive": local:floor-div(7, 2),
  "negative-floor": local:floor-div(-7, 2),
  "negative-trunc": -7 idiv 2,
  "both-negative": local:floor-div(-7, -2)
}
