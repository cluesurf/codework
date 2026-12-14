interface Labeled {
  label: string
}

class Product {
  constructor(public label: string, public price: number) {}
}

function printLabel(item: Labeled): string {
  return `Label is ${item.label}`
}

console.log(printLabel(new Product('Tea', 5)))
