xquery version "3.1";

declare function local:inspect-primes() as xs:integer+ {
  let $primes := [2, 3, 5, 7, 11]
  return (
    array:size($primes),
    $primes(1),
    $primes(array:size($primes))
  )
};

local:inspect-primes()
