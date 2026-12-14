xquery version "3.1";

let $even-squares := array {
  for $number in 1 to 10
  where $number mod 2 = 0
  return $number * $number
}
return $even-squares
