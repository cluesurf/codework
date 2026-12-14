var isReady = true;
var hasError = false;
var can_run = isReady && !hasError;
var blocked = !isReady || hasError;
var strict_check = is_bool(isReady) && !is_bool(1);
