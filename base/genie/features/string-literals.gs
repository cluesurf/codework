[indent=4]

init
    greeting : string = "Hello, \"world\"\n"
    assert (greeting.contains ("\"world\""))
    assert (greeting.has_suffix ("\n"))
    stdout.puts (greeting)
