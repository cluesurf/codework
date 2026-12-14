let isReady: Bool = true;
let hasError: Bool = false;

let canRender: Bool = isReady && !hasError; // true
let isBlocked: Bool = !isReady || hasError; // false
// let bad: Bool = 1; // compile error: integer 1 is not a Bool
