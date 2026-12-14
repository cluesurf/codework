Bool is_ready = TRUE;
Bool has_error = FALSE;
Bool can_run = is_ready && !has_error;
Bool failed = !is_ready || has_error;
// HolyC inherits C truthiness so nonzero integers also evaluate as true
Bool int_truth = (1 != 0);

"can_run=%d failed=%d int_truth=%d\n", can_run, failed, int_truth;
