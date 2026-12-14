export interface Labeled {
  readonly label: string;
}

export class Product {
  constructor(
    public readonly label: string,
    public readonly price: number,
  ) {}
}

export function printLabel(item: Labeled): string {
  return `Label is ${item.label}`;
}

console.log(printLabel(new Product("Tea", 5)));
