mata:
string colvector record_sign(real scalar n, string colvector log)
{
    if (n > 0) {
        log = log \ "pos"
    } else if (n == 0) {
        log = log \ "zero"
    } else {
        log = log \ "neg"
    }
    return(log)
}

log = J(0, 1, "")
log = record_sign(5, log)
log = record_sign(0, log)
log = record_sign(-3, log)
log
end
