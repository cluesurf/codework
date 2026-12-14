# Quoted BitBake variable values spanning lines preserve embedded newlines
ADDRESS = "Line 1
Line 2"

python do_check_address() {
    address = d.getVar("ADDRESS")
    lines = address.splitlines()
    assert len(lines) == 2
    assert lines[0] == "Line 1"
    assert lines[1] == "Line 2"
    bb.note(f"address line count: {len(lines)}")
}
addtask check_address
