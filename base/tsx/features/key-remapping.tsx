export type Getters<T> = {
  [K in keyof T as `get${Capitalize<string & K>}`]: () => T[K];
};

export interface Person {
  readonly name: string;
  readonly age: number;
}

export const getters: Getters<Person> = {
  getName: () => "Ada",
  getAge: () => 36,
};

console.log(getters.getName(), getters.getAge());
