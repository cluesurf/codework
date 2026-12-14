|| Distinct bool values use ~ (not), & (and), and \/ (or)
is_ready :: bool
is_ready = True

has_error :: bool
has_error = False

can_proceed :: bool
can_proceed = is_ready & ~has_error

is_blocked :: bool
is_blocked = ~is_ready \/ has_error

|| Passing num 1 where bool is required is a static type error
