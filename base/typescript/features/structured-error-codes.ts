// Run: tsc --noEmit structured-error-codes.ts
// Reports cataloged diagnostic TS2322: Type 'string' is not assignable to type 'number'.
const validCount: number = 42

// @ts-expect-error TS2322: Type 'string' is not assignable to type 'number'.
const mismatchedCount: number = 'abc'

console.log(validCount, mismatchedCount)
