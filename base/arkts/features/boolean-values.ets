const isReady: boolean = true;
const hasError: boolean = false;

export const canProceed: boolean = isReady && !hasError;
export const blocked: boolean = !isReady || hasError;
export const comparison: boolean = false || (3 > 5);
export const isBoolType: boolean = typeof isReady === "boolean";

// Assigning an integer directly where a boolean is required (`const flag: boolean = 1;`) fails type checking.
console.log(canProceed, blocked, comparison, isBoolType);
