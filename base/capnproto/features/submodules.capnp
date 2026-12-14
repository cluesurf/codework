@0xde97d9e1fbd8757a;

struct Math {
  interface Ops {
    square @0 (x :Int64) -> (result :Int64);
  }

  # Nested submodule addressable independently as Math.Test.
  struct Test {
    struct Assertion {
      input @0 :Int64;
      expected @1 :Int64;
    }

    const squareFive :Assertion = (input = 5, expected = 25);

    interface Suite {
      run @0 (ops :Math.Ops) -> (passed :Bool);
    }
  }
}

using MathOps = Math.Ops;
using MathTestSuite = Math.Test.Suite;
