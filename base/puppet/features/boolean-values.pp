Boolean $is_ready  = true
Boolean $has_error = false

$can_proceed = $is_ready and !$has_error
$is_blocked  = !$is_ready or $has_error
$int_is_bool = (1 =~ Boolean)
notice("proceed=${can_proceed}, blocked=${is_blocked}, int_is_bool=${int_is_bool}")
