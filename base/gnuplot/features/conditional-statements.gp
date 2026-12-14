log = ""
do for [item in "5 0 -3"] {
    n = int(item)
    if (n > 0) {
        log = log . "pos "
    } else if (n == 0) {
        log = log . "zero "
    } else {
        log = log . "neg "
    }
}
print log
