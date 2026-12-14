IMPLEMENTATION Hello_i
REFINES Hello
IMPORTS BASIC_IO
OPERATIONS
  main =
  BEGIN
    // Translates B0 to C and compiles to a standalone native executable
    STRING_WRITE("Hello, Ada!")
  END
END
