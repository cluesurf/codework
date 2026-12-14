unit Aliases {
  -- Both human names resolve to the single content-addressed AST node.
  import add_one : Int -> Int
    from blake3:0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef;

  import increment : Int -> Int
    from blake3:0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef;

  export public same_result : Bool =
    @eq (add_one 41) (increment 41);
}
