module Code

import Data.Buffer

zeroDoubles : Buffer -> Int -> Int -> IO ()
zeroDoubles buf idx count =
  if idx >= count
    then pure ()
    else do
      setDouble buf (idx * 8) 0.0
      zeroDoubles buf (idx + 1) count

mulRowJ : Buffer -> Buffer -> Int -> Int -> Int -> Double -> Int -> IO ()
mulRowJ b c n iRow kRow aik j =
  if j >= n
    then pure ()
    else do
      bkj <- getDouble b ((kRow + j) * 8)
      cij <- getDouble c ((iRow + j) * 8)
      setDouble c ((iRow + j) * 8) (cij + aik * bkj)
      mulRowJ b c n iRow kRow aik (j + 1)

mulRowK : Buffer -> Buffer -> Buffer -> Int -> Int -> Int -> IO ()
mulRowK a b c n i k =
  if k >= n
    then pure ()
    else do
      let iRow = i * n
      let kRow = k * n
      aik <- getDouble a ((iRow + k) * 8)
      mulRowJ b c n iRow kRow aik 0
      mulRowK a b c n i (k + 1)

mulLoop : Buffer -> Buffer -> Buffer -> Int -> Int -> IO ()
mulLoop a b c n i =
  if i >= n
    then pure ()
    else do
      mulRowK a b c n i 0
      mulLoop a b c n (i + 1)

sumTrace : Buffer -> Int -> Int -> Double -> IO Double
sumTrace c n i acc =
  if i >= n
    then pure acc
    else do
      v <- getDouble c ((i * n + i) * 8)
      sumTrace c n (i + 1) (acc + v)

sumAll : Buffer -> Int -> Int -> Double -> IO Double
sumAll c count i acc =
  if i >= count
    then pure acc
    else do
      v <- getDouble c (i * 8)
      sumAll c count (i + 1) (acc + v)

export
multiplyAndSummarize : Buffer -> Buffer -> Buffer -> Int -> IO (Double, Double, Double, Double, Double)
multiplyAndSummarize aBuf bBuf cBuf n = do
  let count = n * n
  zeroDoubles cBuf 0 count
  mulLoop aBuf bBuf cBuf n 0
  tr <- sumTrace cBuf n 0 0.0
  tot <- sumAll cBuf count 0 0.0
  let mid = n `div` 2
  c00 <- getDouble cBuf 0
  cmid <- getDouble cBuf ((mid * n + mid) * 8)
  clast <- getDouble cBuf ((count - 1) * 8)
  pure (tr, tot, c00, cmid, clast)
