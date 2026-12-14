define function parse-positive (text :: <string>) => (n :: <integer>)
  let value = string-to-integer(text);
  if (value <= 0)
    error("expected positive integer, got %d", value);
  end if;
  value
end function;

define function safe-parse (text :: <string>) => (n :: <integer>)
  block ()
    parse-positive(text)
  exception (e :: <error>)
    0
  end block
end function;

safe-parse("-4"); // 0
safe-parse("12"); // 12
