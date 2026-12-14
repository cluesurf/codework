#include <core.p4>

error {
    DivideByZero
}

struct eval_result_t {
    error   err;
    bit<32> value;
}

eval_result_t divideTen(in bit<32> divisor) {
    if (divisor == 32w0) {
        return { err = error.DivideByZero, value = 32w0 };
    }
    bit<32> quotient = (divisor == 32w5) ? 32w2 : 32w1;
    return { err = error.NoError, value = quotient };
}

eval_result_t evalFormula(in bit<32> divisor) {
    eval_result_t part = divideTen(divisor);
    if (part.err != error.NoError) {
        return part; // propagates error.DivideByZero
    }
    return { err = error.NoError, value = part.value + 32w5 };
}
