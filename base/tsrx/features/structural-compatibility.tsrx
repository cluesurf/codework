export interface Labeled {
  label: string
}

export class Product {
  constructor(
    public readonly label: string,
    public readonly price: number,
  ) {}
}

export function printLabel(item: Labeled): string {
  return `Label is ${item.label}`
}

const tea = new Product('Tea', 5)
console.log(printLabel(tea))
