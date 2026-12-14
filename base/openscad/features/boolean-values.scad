// Distinct boolean literals and logical operators
is_ready = true;
has_error = false;

can_run = is_ready && !has_error;
has_fault = !is_ready || has_error;
one_is_bool = is_bool(1);

echo(can_run, has_fault, one_is_bool); // ECHO: true, false, false
