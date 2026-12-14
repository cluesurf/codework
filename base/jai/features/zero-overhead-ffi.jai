#import "Basic";

#if OS == .WINDOWS {
    libm :: #system_library "msvcrt";
} else {
    libm :: #system_library "libm";
}

c_hypot :: (x: float64, y: float64) -> float64 #foreign libm "hypot";

main :: () {
    print("% %\n", c_hypot(3.0, 4.0), c_hypot(5.0, 12.0));
}
