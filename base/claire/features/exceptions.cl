NonPositive <: exception(raw:string)

[parsePositive(text:string) : integer ->
  let n := integer!(text) in
    (if (n <= 0) close(NonPositive(raw = text)),
     n)]

[safeParse(text:string) : integer ->
  try parsePositive(text)
  catch NonPositive 0]
