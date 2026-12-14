# An independent recipe task runs only when invoked directly via -c math_test
def math_square(x):
    return x * x

MATH_FIVE_SQUARED := "${@math_square(5)}"

python do_math_test() {
    assert math_square(5) == 25
    assert math_square(-3) == 9
    assert int(d.getVar("MATH_FIVE_SQUARED")) == 25
    bb.note("math::test passed")
}
# Registered as a standalone task (not wired into do_build)
addtask math_test
do_math_test[nostamp] = "1"
