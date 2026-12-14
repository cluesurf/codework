% $o is a distinct boolean sort incompatible with $int
tff(is_ready_type, type, is_ready: $o).
tff(has_error_type, type, has_error: $o).

tff(is_ready_def, axiom, is_ready <=> $true).
tff(has_error_def, axiom, has_error <=> $false).

tff(boolean_ops_check, conjecture,
    (is_ready & ~ has_error) & ~ (~ is_ready | has_error) ).
