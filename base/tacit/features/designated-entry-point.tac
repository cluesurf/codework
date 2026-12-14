unit Main {
  export public main : Unit -> Int ! IO =
    lambda _.
      let _ = @print "ready\n" in
      0;
}
