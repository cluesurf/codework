(* Sieve of Eratosthenes in classic ML (Poly/ML) *)
structure Code = struct
  fun sievePrimes (limit : int) : LargeInt.int * LargeInt.int * LargeInt.int =
    if limit < 2 then
      (0, 0, 0)
    else
      let
        val isPrime = Word8Array.array (limit + 1, 0w1)
        val () = Word8Array.update (isPrime, 0, 0w0)
        val () = Word8Array.update (isPrime, 1, 0w0)

        fun markMultiples (m, step) =
          if m > limit then ()
          else (Word8Array.update (isPrime, m, 0w0); markMultiples (m + step, step))

        fun sieveLoop p =
          if p * p > limit then ()
          else (
            if Word8Array.sub (isPrime, p) <> 0w0 then
              markMultiples (p * p, p)
            else ();
            sieveLoop (p + 1)
          )

        val () = sieveLoop 2

        fun tally (n, count, lastPrime, total) =
          if n > limit then (count, lastPrime, total)
          else if Word8Array.sub (isPrime, n) <> 0w0 then
            let
              val v = LargeInt.fromInt n
            in
              tally (n + 1, count + 1, v, total + v)
            end
          else
            tally (n + 1, count, lastPrime, total)
      in
        tally (2, 0, 0, 0)
      end
end
