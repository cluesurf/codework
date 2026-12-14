@0xe09ae10196495173;

const primes :List(UInt32) = [2, 3, 5, 7, 11];

struct PrimeSummary {
  length @0 :UInt32;
  first @1 :UInt32;
  last @2 :UInt32;
}

interface PrimeInspector {
  inspectPrimes @0 (values :List(UInt32) = .primes) -> (summary :PrimeSummary);
}

const expectedSummary :PrimeSummary = (length = 5, first = 2, last = 11);
