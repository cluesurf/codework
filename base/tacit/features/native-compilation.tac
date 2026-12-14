-- Build native LLVM binary: tacit compile hello.tac -o hello
unit Main {
  export public main : Unit -> Int ! IO =
    lambda _.
      let _ = @print "Hello, Ada!\n" in
      0;
}
