# Iterate lazily over collections with for-in loops inside BitBake Python tasks
WORDS = "ant bear cat"

def total_chars(words):
    total = 0
    for word in words:
        total += len(word)
    return total

python do_count_chars() {
    words = d.getVar("WORDS").split()
    assert total_chars(words) == 10
    assert total_chars([]) == 0
    bb.note(f"total characters: {total_chars(words)}")
}
addtask count_chars
