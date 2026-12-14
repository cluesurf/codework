# Backslash continues logical assignments and statements across physical lines
CONTINUED_SUM = "\
10 + \
20 + \
30"

def computeContinuedTotal():
    total = 10 + \
        20 + \
        30
    return total

TOTAL_VALUE := "${@computeContinuedTotal()}"

python do_verify_total() {
    assert computeContinuedTotal() == 60
    assert int(d.getVar("TOTAL_VALUE")) == 60
}
addtask verify_total
