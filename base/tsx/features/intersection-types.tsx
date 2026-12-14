export interface Named {
  readonly name: string;
}

export interface Aged {
  readonly age: number;
}

export function badge(person: Named & Aged): string {
  return `${person.name} (${person.age})`;
}

export function PersonBadge(props: Named & Aged) {
  return <span>{badge(props)}</span>;
}

console.log(badge({ name: "Ada", age: 36 }));
