# Lint with the BitBake static analyzer: oelint-adv official-static-linter.bb
SUMMARY = "Sample recipe demonstrating static lint diagnostics"
LICENSE = "MIT"

def evaluate_flag(flag):
    temp = 5
    if flag == True:
        return "enabled"
    return "disabled"

FLAG_STATE := "${@evaluate_flag(True)}"

python do_check_lint_sample() {
    assert d.getVar("FLAG_STATE") == "enabled"
}
addtask check_lint_sample
