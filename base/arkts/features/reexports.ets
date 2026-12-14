// Facade module `prelude.ets` publicly reexports `clamp` from `./math_internal`.
export { clamp } from "./math_internal";

// Callers import `clamp` from `./prelude` without referencing `./math_internal`:
import { clamp as facadeClamp } from "./prelude";

console.log(facadeClamp(15, 0, 10));
console.log(facadeClamp(-2, 0, 10));
