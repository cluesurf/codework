# Raise and catch exceptions inside BitBake Python functions and tasks
def parsePositive(text):
    value = int(text)
    if value <= 0:
        raise ValueError(f"expected positive integer, got {text}")
    return value

def safePositive(text):
    try:
        return parsePositive(text)
    except ValueError:
        return 0

POSITIVE_OK := "${@safePositive('12')}"
POSITIVE_FALLBACK := "${@safePositive('-4')}"

python do_check_exceptions() {
    assert int(d.getVar("POSITIVE_OK")) == 12
    assert int(d.getVar("POSITIVE_FALLBACK")) == 0
}
addtask check_exceptions
