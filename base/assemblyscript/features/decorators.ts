// AssemblyScript decorators are compile-time annotations: `@inline` directs codegen,
// while custom decorators like `@traceCalls` run via `asc --transform ./trace.mjs`.
export const history = new Array<i32>();

export class Calculator {
  @inline
  private record(value: i32): void {
    history.push(value);
  }

  @traceCalls
  triple(value: i32): i32 {
    this.record(value);
    return value * 3;
  }
}

const calculator = new Calculator();
assert(calculator.triple(4) == 12);
assert(calculator.triple(7) == 21);
assert(history.length == 2 && history[0] == 4 && history[1] == 7);
