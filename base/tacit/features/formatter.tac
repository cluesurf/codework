-- Canonical byte-exact output emitted by `tacit format greeting.tac`.
unit Greeting {
  export public greet : Text -> Text =
    lambda name. @concat "Hello, " name;
}
