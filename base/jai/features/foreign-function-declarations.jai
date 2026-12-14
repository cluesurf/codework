#import "Basic";

#if OS == .WINDOWS {
    crt :: #system_library "msvcrt";
} else {
    crt :: #system_library "libc";
}

c_abs :: (value: s32) -> s32 #foreign crt "abs";

main :: () {
    print("% %\n", c_abs(-42), c_abs(17));
}
