export interface Box<T> {
  readonly value: T;
}

export type Boxed<T extends readonly unknown[]> = {
  [K in keyof T]: Box<T[K]>;
};

export const validPair: Boxed<[number, string]> = [{ value: 1 }, { value: "ok" }];

// @ts-expect-error TS2322: tuple element types are preserved per index.
export const swappedPair: Boxed<[number, string]> = [{ value: "ok" }, { value: 1 }];

console.log(validPair[0].value, validPair[1].value);
