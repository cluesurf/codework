const SIGN_NEG: i32 = -1;
const SIGN_ZERO: i32 = 0;
const SIGN_POS: i32 = 1;

fn recordSign(n: i32, log: ptr<function, array<i32, 4>>, count: ptr<function, u32>) {
    if (n > 0) {
        (*log)[*count] = SIGN_POS;
    } else if (n == 0) {
        (*log)[*count] = SIGN_ZERO;
    } else {
        (*log)[*count] = SIGN_NEG;
    }
    *count += 1u;
}
