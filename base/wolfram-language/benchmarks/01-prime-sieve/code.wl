PrimeSieveSummary[limit_Integer] := Module[
  {isPrime, p, m, primes},
  If[limit < 2, Return[{0, 0, 0}]];
  isPrime = ConstantArray[1, limit];
  isPrime[[1]] = 0;
  p = 2;
  While[p * p <= limit,
    If[isPrime[[p]] == 1,
      For[m = p * p, m <= limit, m += p,
        isPrime[[m]] = 0;
      ];
    ];
    p++;
  ];
  primes = Flatten[Position[isPrime, 1]];
  {Length[primes], Last[primes], Total[primes]}
];
