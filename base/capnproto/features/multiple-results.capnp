@0xd7ea59616c51f896;

interface Arithmetic {
  divmod @0 (dividend :Int64, divisor :Int64) -> (quotient :Int64, remainder :Int64);
}

struct DivmodSample {
  dividend @0 :Int64;
  divisor @1 :Int64;
  quotient @2 :Int64;
  remainder @3 :Int64;
}

const sampleDivmod :DivmodSample = (
  dividend = 17,
  divisor = 5,
  quotient = 3,
  remainder = 2
);
