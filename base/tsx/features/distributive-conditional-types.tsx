export type ToList<T> = T extends unknown ? T[] : never;
export type StringOrNumberList = ToList<string | number>;

export const words: StringOrNumberList = ["a", "b"];
export const numbers: StringOrNumberList = [1, 2];

// @ts-expect-error TS2322: mixed (string | number)[] is rejected by string[] | number[]
export const invalidMixed: StringOrNumberList = ["a", 1];

console.log(words, numbers);
