unit Ports {
  export public type Result ok err =
    | Ok ok
    | Err err;

  export public parse_port : Text -> Result Int Text =
    lambda text.
      match @parse_int text {
        Some port =>
          if @ge port 1 && @le port 65535 then Ok port
          else Err "port out of range",
        None => Err "invalid integer"
      };

  export public valid : Result Int Text = parse_port "8080";
  export public zero_err : Result Int Text = parse_port "0";
  export public bad_err : Result Int Text = parse_port "abc";
}
