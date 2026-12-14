/* RAISE SYNTAX throws a condition caught by SIGNAL ON SYNTAX */
say safe_positive("12")
say safe_positive("-4")
exit 0

::routine parse_positive
  use strict arg text
  if \datatype(text, "N") | text <= 0 then
    raise syntax 93.900 array ("Expected a positive number")
  return text + 0

::routine safe_positive
  use strict arg text
  signal on syntax name handle_error
  return parse_positive(text)
handle_error:
  return 0
