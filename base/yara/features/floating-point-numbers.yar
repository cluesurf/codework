import "math"

rule FloatingPointArea
{
    condition:
        // IEEE-754 double precision arithmetic inside YARA expressions
        (3.141592653589793 * 2.5 * 2.5) > 19.63 and
        (3.141592653589793 * 2.5 * 2.5) < 19.64 and
        math.entropy(0, filesize) >= 0.0
}
