export class Value {}

export class TextValue extends Value {
  text: string;
  constructor(text: string) {
    super();
    this.text = text;
  }
}

export class NumberValue extends Value {
  amount: i32;
  constructor(amount: i32) {
    super();
    this.amount = amount;
  }
}

export function stringLengthOrMinusOne(value: Value): i32 {
  if (value instanceof TextValue) {
    return value.text.length;
  }
  return -1;
}

assert(stringLengthOrMinusOne(new TextValue("hello")) == 5);
assert(stringLengthOrMinusOne(new NumberValue(42)) == -1);
