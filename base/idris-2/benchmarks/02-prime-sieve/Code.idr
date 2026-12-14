module Code

import Data.Buffer

fillBuffer : Buffer -> Int -> Int -> Bits8 -> IO ()
fillBuffer buf i end val =
  if i > end
    then pure ()
    else do
      setBits8 buf i val
      fillBuffer buf (i + 1) end val

markMultiples : Buffer -> Int -> Int -> Int -> IO ()
markMultiples buf step limit m =
  if m > limit
    then pure ()
    else do
      setBits8 buf m 0
      markMultiples buf step limit (m + step)

sieveLoop : Buffer -> Int -> Int -> IO ()
sieveLoop buf limit p =
  if p * p > limit
    then pure ()
    else do
      flag <- getBits8 buf p
      if flag /= 0
        then markMultiples buf p limit (p * p)
        else pure ()
      sieveLoop buf limit (p + 1)

collectPrimes : Buffer -> Int -> Int -> Integer -> Integer -> Integer -> IO (Integer, Integer, Integer)
collectPrimes buf limit i count lastPrime total =
  if i > limit
    then pure (count, lastPrime, total)
    else do
      flag <- getBits8 buf i
      if flag /= 0
        then
          let v = cast {to=Integer} i
          in collectPrimes buf limit (i + 1) (count + 1) v (total + v)
        else collectPrimes buf limit (i + 1) count lastPrime total

export
sieve : Int -> IO (Maybe (Integer, Integer, Integer))
sieve limit =
  if limit < 2
    then pure (Just (0, 0, 0))
    else do
      Just buf <- newBuffer (limit + 1)
        | Nothing => pure Nothing
      setBits8 buf 0 0
      setBits8 buf 1 0
      fillBuffer buf 2 limit 1
      sieveLoop buf limit 2
      res <- collectPrimes buf limit 2 0 0 0
      pure (Just res)
