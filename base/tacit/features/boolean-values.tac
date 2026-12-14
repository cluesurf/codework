unit Booleans {
  export public is_ready : Bool = true;
  export public has_error : Bool = false;

  -- Strict booleans: integers like 1 are rejected where Bool is expected.
  export public can_proceed : Bool = is_ready && @not has_error;
  export public is_blocked : Bool = @not is_ready || has_error;
}
