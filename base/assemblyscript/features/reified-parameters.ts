export class Item {}

export class IntItem extends Item {
  value: i32;
  constructor(value: i32) { super(); this.value = value; }
}

export class TextItem extends Item {
  value: string;
  constructor(value: string) { super(); this.value = value; }
}

export function filterByType<T extends Item>(items: Array<Item>): Array<T> {
  const matches = new Array<T>();
  for (let index: i32 = 0; index < items.length; index++) {
    const item = items[index];
    if (item instanceof T) matches.push(changetype<T>(item));
  }
  return matches;
}

const mixed: Array<Item> = [
  new IntItem(1), new TextItem("red"), new IntItem(2), new TextItem("blue"),
];
const texts = filterByType<TextItem>(mixed);
const ints = filterByType<IntItem>(mixed);
assert(texts.length == 2 && texts[0].value == "red" && texts[1].value == "blue");
assert(ints.length == 2 && ints[0].value == 1 && ints[1].value == 2);
