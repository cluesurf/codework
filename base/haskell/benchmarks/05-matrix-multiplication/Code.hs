{-# LANGUAGE BangPatterns #-}

module Code (multiplyAndSummarize) where

import Data.Array.IO (IOUArray, newArray, newListArray, readArray, writeArray)

forLoop :: Int -> Int -> (Int -> IO ()) -> IO ()
forLoop !start !end f = go start
  where
    go !i
      | i >= end = return ()
      | otherwise = f i >> go (i + 1)
{-# INLINE forLoop #-}

multiplyAndSummarize :: Int -> [Double] -> [Double] -> IO (Double, Double, Double, Double, Double)
multiplyAndSummarize n aVals bVals = do
  let !count = n * n
  a <- newListArray (0, count - 1) aVals :: IO (IOUArray Int Double)
  b <- newListArray (0, count - 1) bVals :: IO (IOUArray Int Double)
  c <- newArray (0, count - 1) 0.0 :: IO (IOUArray Int Double)

  forLoop 0 n $ \i -> do
    let !iRow = i * n
    forLoop 0 n $ \k -> do
      !aik <- readArray a (iRow + k)
      let !kRow = k * n
      forLoop 0 n $ \j -> do
        !bkj <- readArray b (kRow + j)
        !cij <- readArray c (iRow + j)
        writeArray c (iRow + j) (cij + aik * bkj)

  let sumTrace !i !acc
        | i >= n = return acc
        | otherwise = do
            v <- readArray c (i * n + i)
            sumTrace (i + 1) (acc + v)

      sumAll !i !acc
        | i >= count = return acc
        | otherwise = do
            v <- readArray c i
            sumAll (i + 1) (acc + v)

  !trace <- sumTrace 0 0.0
  !total <- sumAll 0 0.0
  let !mid = n `div` 2
  !c00 <- readArray c 0
  !cmid <- readArray c (mid * n + mid)
  !clast <- readArray c (count - 1)
  return (trace, total, c00, cmid, clast)
