# Conditional if/elif/else statements execute exactly one matching branch
def record_sign(n, log):
    if n > 0:
        log.append("pos")
    elif n == 0:
        log.append("zero")
    else:
        log.append("neg")

python do_check_signs() {
    positive_log = []
    zero_log = []
    negative_log = []
    record_sign(4, positive_log)
    record_sign(0, zero_log)
    record_sign(-9, negative_log)
    assert positive_log == ["pos"]
    assert zero_log == ["zero"]
    assert negative_log == ["neg"]
}
addtask check_signs
