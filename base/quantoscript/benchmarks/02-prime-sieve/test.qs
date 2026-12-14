from "code.qs" import sieve_primes

arguments = args()
limit = 1000000
if len(arguments) >= 1 {
    limit = int(arguments[1])
}

result = sieve_primes(limit)
print(str(result[1]) + " " + str(result[2]) + " " + str(result[3]))
