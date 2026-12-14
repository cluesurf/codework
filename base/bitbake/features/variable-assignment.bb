# Sequential variable assignments replace the stored value in BitBake
SCORE := "10"
SCORE := "${@int(d.getVar('SCORE')) + 15}"
SCORE = "40"

python do_check_score() {
    score = int(d.getVar("SCORE"))
    assert score == 40
    bb.note(f"final score: {score}")
}
addtask check_score
