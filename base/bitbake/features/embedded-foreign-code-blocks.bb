# BitBake embeds verbatim Python blocks alongside declarative recipe metadata
ARG_A = "7"
ARG_B = "5"

def addFast(a, b):
    return int(a) + int(b)

SUM_ONE := "${@addFast(7, 5)}"
SUM_TWO := "${@addFast(-3, 9)}"

python do_add_fast() {
    a = int(d.getVar("ARG_A"))
    b = int(d.getVar("ARG_B"))
    total = addFast(a, b)
    assert total == 12
    assert int(d.getVar("SUM_ONE")) == 12
    assert int(d.getVar("SUM_TWO")) == 6
    bb.note(f"addFast({a}, {b}) = {total}")
}
addtask add_fast
