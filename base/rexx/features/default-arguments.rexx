/* ooREXX routines declare default parameter values in USE STRICT ARG */
say greet("Ada")
say greet("Ada", "?")
exit 0

::routine greet
  use strict arg name, punctuation = "!"
  return "Hello, " || name || punctuation
