unit Strings {
  export public greeting : Text =
    "Hello, \"world\"\n";

  export public has_quote : Bool =
    @contains greeting "\"";

  export public ends_with_newline : Bool =
    @ends_with greeting "\n";
}
