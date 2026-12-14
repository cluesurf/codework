// Import only min and max from ./stats; other exports such as abs stay unbound.
import { min; max } "./stats";

let smallest : Int = min(3, 7);
let largest : Int = max(3, 7);

assert (smallest == 3);
assert (largest == 7);
// abs(-3); // compile error: unbound variable abs
