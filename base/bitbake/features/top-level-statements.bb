# BitBake evaluates top-level recipe statements in order with no main function
FACTOR_LEFT = "6"
FACTOR_RIGHT = "7"

# Immediate ':=' expansion computes total = 6 * 7 and emits "42" at top level
TOTAL := "${@int(d.getVar('FACTOR_LEFT')) * int(d.getVar('FACTOR_RIGHT'))}"
_EMIT := "${@bb.plain(d.getVar('TOTAL'))}"
