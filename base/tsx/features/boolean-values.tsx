export const isReady = true;
export const hasError = false;

export const canProceed = isReady && !hasError;
export const blocked = !isReady || hasError;
export const comparison = false || 3 > 5;
export const isBooleanType = typeof isReady === "boolean";

// Strict static typing rejects numeric truthiness where a boolean is required:
// const invalid: boolean = 1; // TS2322: Type 'number' is not assignable to type 'boolean'.
console.log({ canProceed, blocked, comparison, isBooleanType });
