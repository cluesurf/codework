IMPLEMENTATION Greeter_i
REFINES Greeter
OPERATIONS
  msg <-- greet(name) =
  BEGIN
    // B0 implementation transpiles via Atelier B krt/b2c to readable C or Ada
    msg := "Hello, Ada!"
  END
END
