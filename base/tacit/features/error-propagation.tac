unit PortChecks {
  export public type Result ok err = | Ok ok | Err err;

  export public parse_port : Text -> Result Int Text =
    lambda raw.
      match @parse_int raw {
        Some p => if @ge p 1 && @le p 65535 then Ok p else Err "out of range",
        None => Err "not a number"
      };

  export public check_privileged : Int -> Result Int Text =
    lambda port.
      if @lt port 1024 then Err "privileged port" else Ok port;

  export public open_port : Text -> Result Int Text =
    lambda raw.
      match parse_port raw {
        Err msg => Err msg,
        Ok port => check_privileged port
      };
}
