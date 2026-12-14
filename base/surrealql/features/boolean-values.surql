LET $is_ready: bool = true;
LET $has_error: bool = false;

RETURN {
  can_run: $is_ready && !$has_error,
  blocked: !$is_ready || $has_error,
  int_is_bool: type::is::bool(1),
};
