MACHINE GreetingStrings
CONSTANTS greeting
PROPERTIES
  greeting : STRING &
  greeting = "Hello, \"world\"\n"
OPERATIONS
  ok <-- hasExpectedGreeting =
  BEGIN
    ok := bool(greeting = "Hello, \"world\"\n")
  END
END
