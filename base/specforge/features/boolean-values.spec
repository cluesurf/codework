spec "boolean-logic" {
  version "0.1.0"
}

type bool_flag "Strict boolean truth value (true or false)" {
  status verified
}

behavior check_flags "Evaluate is_ready && !has_error and !is_ready || has_error" {
  status   verified
  contract "With is_ready = true and has_error = false: returns (true, false); rejects raw integer 1"
  types    [bool_flag]

  verify unit "is_ready && !has_error is true and !is_ready || has_error is false"
}
