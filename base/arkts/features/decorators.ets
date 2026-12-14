export const history: number[] = [];

function traceCalls(
  _target: object,
  _propertyKey: string,
  descriptor: TypedPropertyDescriptor<(value: number) => number>,
): TypedPropertyDescriptor<(value: number) => number> {
  const original = descriptor.value;
  if (original !== undefined) {
    descriptor.value = (value: number): number => {
      history.push(value);
      return original(value);
    };
  }
  return descriptor;
}

export class Multiplier {
  @traceCalls
  triple(x: number): number {
    return x * 3;
  }
}

const multiplier: Multiplier = new Multiplier();
console.log(multiplier.triple(4), multiplier.triple(7), history);
