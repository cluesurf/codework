define function format-id (id :: type-union(<integer>, <string>)) => (text :: <string>)
  select (id by instance?)
    <integer> => concatenate("#", integer-to-string(id));
    <string>  => concatenate("@", id);
  end select
end function;

format-id(42);    // "#42"
format-id("ada"); // "@ada"
