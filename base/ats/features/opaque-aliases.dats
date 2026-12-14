#include "share/atspre_staload.hats"

abstype token

extern fun issue_token (raw: String): token
extern fun token_prefix (tok: token): string

local
  assume token = String
in
  implement issue_token (raw) = raw

  implement token_prefix (tok) = let
    val [n:int] text = tok
    val length = string_length (text)
  in
    if length >= i2sz 3 then
      strnptr2string (string_make_substring (text, i2sz 0, i2sz 3))
    else text
  end
end

implement main0 () = let
  val issued = issue_token ("abc123")
  val prefix = token_prefix (issued)
  // Outside the local block, raw strings cannot be passed as token:
  // val bad = token_prefix ("abc123")
  val () = assertloc (prefix = "abc")
in
  println! (prefix)
end
