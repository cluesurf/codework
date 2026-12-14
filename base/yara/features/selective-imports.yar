import "math"

rule SelectiveMathImport
{
    condition:
        // Only the math module is imported; symbols from unimported modules like pe are unbound
        math.min(3, 7) == 3 and math.max(3, 7) == 7
}
