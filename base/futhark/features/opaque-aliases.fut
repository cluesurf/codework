module type AUTH = {
  type~ token
  val issue_token [n] : [n]u8 -> token
  val token_prefix : token -> [3]u8
}

module Auth : AUTH = {
  type~ token = []u8
  def issue_token [n] (raw: [n]u8) : token = raw
  def token_prefix (t: token) : [3]u8 = take 3 t
}

entry main : [3]u8 =
  let issued = Auth.issue_token "abc123"
  -- Calling `Auth.token_prefix "abc123"` fails because `Auth.token` is opaque.
  in Auth.token_prefix issued
