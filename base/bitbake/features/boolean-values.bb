# BitBake variables are strings; convert via bb.utils.to_boolean() for strict bools
IS_READY = "1"
HAS_ERROR = "0"

python do_check_booleans() {
    isReady = bb.utils.to_boolean(d.getVar("IS_READY"))
    hasError = bb.utils.to_boolean(d.getVar("HAS_ERROR"))

    assert (isReady and not hasError) is True
    assert (not isReady or hasError) is False
    assert (False or (3 > 5)) is False
    assert type(isReady) is bool
    assert type(1) is not bool
}
addtask check_booleans
