# BitBake recipe strings and embedded Python literals interpret escapes
QUOTED_GREETING = "Hello, \"world\""

python do_check_greeting() {
    greeting = "Hello, \"world\"\n"
    assert greeting == 'Hello, "world"\n'
    assert len(greeting) == 15
    assert greeting.endswith("\n")
    assert d.getVar("QUOTED_GREETING") == 'Hello, "world"'
}
addtask check_greeting
