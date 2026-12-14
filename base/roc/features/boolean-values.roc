module [is_ready, has_error, can_proceed, blocked]

is_ready : Bool
is_ready = Bool.true

has_error : Bool
has_error = Bool.false

can_proceed : Bool
can_proceed = is_ready && !has_error

blocked : Bool
blocked = !is_ready || has_error

# Integers such as `1` cannot be used where a `Bool` is expected.
expect can_proceed == Bool.true
expect blocked == Bool.false
expect (Bool.false || (3 > 5)) == Bool.false
