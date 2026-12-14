{-# LANGUAGE BangPatterns #-}

module Main (main) where

import Data.Array.IO (IOUArray, newArray, readArray, writeArray)
import Data.Int (Int64)
import Data.Maybe (fromMaybe)
import Data.Word (Word8)
import System.Environment (getArgs)
import Text.Read (readMaybe)

markMultiples :: IOUArray Int Word8 -> Int -> Int -> Int -> IO ()
markMultiples arr step limit !m
  | m > limit = return ()
  | otherwise = do
      writeArray arr m 0
      markMultiples arr step limit (m + step)

sieveLoop :: IOUArray Int Word8 -> Int -> Int -> IO ()
sieveLoop arr limit !p
  | p * p > limit = return ()
  | otherwise = do
      flag <- readArray arr p
      if flag /= 0
        then markMultiples arr p limit (p * p)
        else return ()
      sieveLoop arr limit (p + 1)

collectPrimes :: IOUArray Int Word8 -> Int -> Int -> Int64 -> Int64 -> Int64 -> IO (Int64, Int64, Int64)
collectPrimes arr limit !i !cnt !lastP !total
  | i > limit = return (cnt, lastP, total)
  | otherwise = do
      flag <- readArray arr i
      if flag /= 0
        then
          let !v = fromIntegral i
          in collectPrimes arr limit (i + 1) (cnt + 1) v (total + v)
        else collectPrimes arr limit (i + 1) cnt lastP total

main :: IO ()
main = do
  args <- getArgs
  let limit = case args of
        (s : _) -> max 0 (fromMaybe 1000000 (readMaybe s))
        [] -> 1000000
  if limit < 2
    then putStrLn "0 0 0"
    else do
      isPrime <- newArray (0, limit) 1 :: IO (IOUArray Int Word8)
      writeArray isPrime 0 0
      writeArray isPrime 1 0
      sieveLoop isPrime limit 2
      (cnt, lastP, total) <- collectPrimes isPrime limit 2 0 0 0
      putStrLn (show cnt ++ " " ++ show lastP ++ " " ++ show total)
