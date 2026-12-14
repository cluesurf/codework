comment Strict boolean values true and false with logical operators;
vars is_ready has_error;
true -> is_ready;
false -> has_error;
is_ready and not(has_error) =>
not(is_ready) or has_error =>
isboolean(1) =>
