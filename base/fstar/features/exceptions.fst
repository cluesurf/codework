module Exceptions

open FStar.All

exception NonPositive of int

let parse_positive (text : string) : ML int =
  let value =
    if text = "12" then 12
    else if text = "-4" then -4
    else 0
  in
  if value <= 0 then raise (NonPositive value)
  else value

let safe_positive (text : string) : ML int =
  try parse_positive text
  with | NonPositive _ -> 0
