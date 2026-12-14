Module: hello

// Compile to a standalone native binary with Open Dylan:
//   dylan-compiler -build hello.lid
//   ./_build/bin/hello
define function main () => ()
  format-out("Hello, Ada!\n");
end function;

main();
