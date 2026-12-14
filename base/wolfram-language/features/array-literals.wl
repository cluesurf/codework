(* Lists use curly-brace literal syntax with built-in sequence accessors *)
inspectPrimes[] := Module[{primes = {2, 3, 5, 7, 11}},
  {Length[primes], First[primes], Last[primes]}
];

Print[inspectPrimes[]]; (* {5, 2, 11} *)
