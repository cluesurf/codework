/* Compile to portable ooREXX bytecode and run on the managed VM:
   rexxc hello.rexx hello.rexxc
   rexx hello.rexxc
*/
say greet_user("Ada")
exit 0

::routine greet_user public
  use strict arg name
  return "Hello, " || name || "!"
