{-# LANGUAGE BinaryLiterals #-}
module RadixLiterals (binaryFortyTwo, octalFortyTwo, hexFortyTwo, allEqual) where

binaryFortyTwo :: Int
binaryFortyTwo = 0b101010

octalFortyTwo :: Int
octalFortyTwo = 0o52

hexFortyTwo :: Int
hexFortyTwo = 0x2A

allEqual :: Bool
allEqual = binaryFortyTwo == octalFortyTwo && octalFortyTwo == hexFortyTwo

main :: IO ()
main = print (binaryFortyTwo, octalFortyTwo, hexFortyTwo, allEqual)
