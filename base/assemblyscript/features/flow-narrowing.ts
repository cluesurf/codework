// AssemblyScript narrows class hierarchies via `instanceof` and nullables via `!== null`.
export class Input {}

export class TextInput extends Input {
  text: string;
  constructor(text: string) { super(); this.text = text; }
}

export class NumberInput extends Input {
  amount: i32;
  constructor(amount: i32) { super(); this.amount = amount; }
}

export function measure(value: Input): i32 {
  if (value instanceof TextInput) {
    return value.text.length;
  }
  if (value instanceof NumberInput) {
    return value.amount;
  }
  return 0;
}

assert(measure(new TextInput("ada")) == 3);
assert(measure(new NumberInput(42)) == 42);
