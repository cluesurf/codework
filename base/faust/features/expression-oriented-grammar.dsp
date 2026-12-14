// Every FAUST definition is an expression with no statements or mutable variables.
// Numeric signals encode parity directly (0 = "even", 1 = "odd") via select2.
import("stdfaust.lib");

parity(n) = select2(n % 2 == 0, 1, 0);

// Evaluate parity(4) -> 0 ("even") and parity(7) -> 1 ("odd")
labelForFour = parity(4);
labelForSeven = parity(7);

process = labelForFour, labelForSeven;
