# BitBake supports += on recipe variables and in-place += inside Python blocks
BUILD_FLAGS = "-Wall"
BUILD_FLAGS += "-O2"

def bumpSlot(counts, getIndex):
    counts[getIndex()] += 5

python do_verify_compound() {
    counts = [10, 20]
    callCounter = 0

    def getIndex():
        nonlocal callCounter
        callCounter += 1
        return 1

    bumpSlot(counts, getIndex)
    assert counts == [10, 25]
    assert callCounter == 1
    assert d.getVar("BUILD_FLAGS") == "-Wall -O2"
}
addtask verify_compound
