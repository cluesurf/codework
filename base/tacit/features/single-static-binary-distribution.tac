-- Compile standalone static binary: tacit compile --static hello.tac -o hello
-- Verify zero dynamic deps: file hello && ldd hello
unit Main {
  export public main : Unit -> Int ! IO =
    lambda _.
      let _ = @print "Hello, Ada!\n" in
      0;
}
