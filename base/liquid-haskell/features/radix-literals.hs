{-# LANGUAGE BinaryLiterals #-}

module RadixLiterals (binaryVal, octalVal, hexVal, allEqual) where

{-@ binaryVal :: { v:Int | v == 42 } @-}
binaryVal :: Int
binaryVal = 0b101010

{-@ octalVal :: { v:Int | v == 42 } @-}
octalVal :: Int
octalVal = 0o52

{-@ hexVal :: { v:Int | v == 42 } @-}
hexVal :: Int
hexVal = 0x2A

{-@ allEqual :: { v:Bool | v } @-}
allEqual :: Bool
allEqual = binaryVal == octalVal && octalVal == hexVal

main :: IO ()
main = print (binaryVal, octalVal, hexVal, allEqual)
