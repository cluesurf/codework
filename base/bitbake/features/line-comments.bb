# Full-line comments begin with '#' at recipe level and inside embedded blocks

# Double the input integer and return the scaled result
def doubleValue(n):
    return 2 * n  # multiply input by 2

DOUBLED_POS := "${@doubleValue(6)}"
DOUBLED_NEG := "${@doubleValue(-3)}"

python do_verify_double() {
    # Confirm both positive and negative inputs double cleanly
    assert int(d.getVar("DOUBLED_POS")) == 12
    assert int(d.getVar("DOUBLED_NEG")) == -6
}
addtask verify_double
