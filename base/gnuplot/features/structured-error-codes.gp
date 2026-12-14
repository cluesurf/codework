# Gnuplot records structured numeric error status in GPVAL_ERRNO and GPVAL_ERRMSG
reset errors
value = 42
if (GPVAL_ERRNO == 0) {
    print sprintf("ok: value=%d errno=%d", value, GPVAL_ERRNO)
} else {
    print sprintf("error %d: %s", GPVAL_ERRNO, GPVAL_ERRMSG)
}
