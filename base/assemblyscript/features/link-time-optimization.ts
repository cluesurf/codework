// Whole-program Binaryen optimization inlines across module boundaries and folds constants:
// asc link-time-optimization.ts --optimizeLevel 3 --converge --outFile app.wasm
namespace mathUnit {
  export function doubleVal(value: i32): i32 {
    return value * 2;
  }
}

export function runMain(): i32 {
  return mathUnit.doubleVal(21);
}

assert(runMain() == 42);
