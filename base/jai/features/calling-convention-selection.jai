#import "Basic";

C_Binary_Op :: #type (s32, s32) -> s32 #c_call;

add_integers :: (left: s32, right: s32) -> s32 #c_call {
    return left + right;
}

invoke_c_abi :: (callback: C_Binary_Op, a: s32, b: s32) -> s32 {
    return callback(a, b);
}

main :: () {
    print("%\n", invoke_c_abi(add_integers, 19, 23));
}
