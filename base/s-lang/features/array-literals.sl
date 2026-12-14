% Bracket syntax allocates contiguous typed arrays directly from literal elements
define inspect_primes()
{
   variable primes = [2, 3, 5, 7, 11];
   return (length(primes), primes[0], primes[-1]);
}

variable count, head, tail;
(count, head, tail) = inspect_primes();
vmessage("len=%d first=%d last=%d", count, head, tail);
