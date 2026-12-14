# doubleValue: rewrite each input integer n into 2 * n
/^[0-9][0-9]*$/{
    s/^\(.*\)$/2 * \1/ ; # multiply input n by 2
}
