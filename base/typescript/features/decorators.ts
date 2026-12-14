export const history: number[] = []

function traceCalls<This>(
  target: (this: This, value: number) => number,
  _context: ClassMethodDecoratorContext<This, (this: This, value: number) => number>,
): (this: This, value: number) => number {
  return function (this: This, value: number): number {
    history.push(value)
    return target.call(this, value)
  }
}

export class Calculator {
  @traceCalls
  triple(x: number): number {
    return x * 3
  }
}

const calculator = new Calculator()
console.log(calculator.triple(4), calculator.triple(7), history)
