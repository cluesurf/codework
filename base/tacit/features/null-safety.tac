unit Lookup {
  export public type Option a =
    | Some a
    | None;

  export public find_city : Text -> Option Text =
    lambda code.
      if @eq code "BKY" then Some "Berkeley" else None;

  export public resolve_city : Text -> Text =
    lambda code.
      match find_city code {
        Some city => city,
        None => "unknown"
      };

  export public found : Text = resolve_city "BKY";
  export public missing : Text = resolve_city "ZZZ";
}
