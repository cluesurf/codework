export class Box<T> {
  constructor(public readonly value: T) {}
}

export function sameRuntimeBox(): boolean {
  const numberBox = new Box<number>(1);
  const stringBox = new Box<string>("a");
  return numberBox.constructor === stringBox.constructor;
}

console.log(sameRuntimeBox());
