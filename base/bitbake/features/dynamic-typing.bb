# Runtime values carry type tags so one binding can hold int then str
def dynamicSequence():
    slot = 10
    first = slot + 5
    slot = "ten"
    second = len(slot)
    return [first, second]

python do_check_dynamic_typing() {
    results = dynamicSequence()
    assert results == [15, 3]
    bb.note(f"dynamic sequence: {results}")
}
addtask check_dynamic_typing
