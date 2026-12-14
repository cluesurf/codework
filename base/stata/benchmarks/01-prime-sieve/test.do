clear all
quietly do "code.do"

mata:
small = prime_sieve_summary(10)
if (small[1] != 4 | small[2] != 7 | small[3] != 17) {
    errprintf("FAIL N=10 mismatch\n")
    exit(1)
}
printf("%1.0f %1.0f %1.0f\n", small[1], small[2], small[3])

medium = prime_sieve_summary(10000)
if (medium[1] != 1229 | medium[2] != 9973 | medium[3] != 5736396) {
    errprintf("FAIL N=10000 mismatch\n")
    exit(1)
}
printf("%1.0f %1.0f %1.0f\n", medium[1], medium[2], medium[3])
end
