-- Compile ahead of time to a standalone native machine-code executable:
--   futhark c native-compilation.fut -o hello
--   ./hello
entry main : []u8 =
  "Hello, Ada!"
