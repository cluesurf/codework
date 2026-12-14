module Code

import Data.Buffer
import Data.IOArray
import Data.IORef
import Data.List
import Data.String

record WordTable where
  constructor MkWordTable
  capRef : IORef Int
  sizeRef : IORef Int
  arrRef : IORef (IOArray (String, Int))

fnv1aHash : String -> Int
fnv1aHash s = go (unpack s) 2166136261
  where
    go : List Char -> Int -> Int
    go [] h = if h < 0 then negate h else h
    go (c :: cs) h =
      let next = ((h * 16777619) + ord c) `mod` 2147483647
      in go cs (if next < 0 then negate next else next)

newWordTable : Int -> IO WordTable
newWordTable cap = do
  cRef <- newIORef cap
  sRef <- newIORef 0
  arr <- newArray cap
  aRef <- newIORef arr
  pure (MkWordTable cRef sRef aRef)

insertIntoArray : IOArray (String, Int) -> Int -> String -> Int -> IO Bool
insertIntoArray arr cap key delta = probe ((fnv1aHash key) `mod` cap)
  where
    probe : Int -> IO Bool
    probe idx = do
      slot <- readArray arr idx
      case slot of
        Nothing => do
          _ <- writeArray arr idx (key, delta)
          pure True
        Just (k, v) =>
          if k == key
            then do
              _ <- writeArray arr idx (key, v + delta)
              pure False
            else probe ((idx + 1) `mod` cap)

rehashInto : IOArray (String, Int) -> IOArray (String, Int) -> Int -> Int -> Int -> IO ()
rehashInto oldArr newArr oldCap newCap i =
  if i >= oldCap
    then pure ()
    else do
      slot <- readArray oldArr i
      case slot of
        Just (k, v) => do
          _ <- insertIntoArray newArr newCap k v
          rehashInto oldArr newArr oldCap newCap (i + 1)
        Nothing => rehashInto oldArr newArr oldCap newCap (i + 1)

incrementWord : WordTable -> String -> IO ()
incrementWord tbl key = do
  cap <- readIORef (capRef tbl)
  sz <- readIORef (sizeRef tbl)
  if sz * 2 >= cap
    then do
      let newCap = cap * 2
      oldArr <- readIORef (arrRef tbl)
      newArr <- newArray newCap
      rehashInto oldArr newArr cap newCap 0
      writeIORef (capRef tbl) newCap
      writeIORef (arrRef tbl) newArr
    else pure ()
  curCap <- readIORef (capRef tbl)
  curArr <- readIORef (arrRef tbl)
  inserted <- insertIntoArray curArr curCap key 1
  if inserted
    then modifyIORef (sizeRef tbl) (+ 1)
    else pure ()

collectEntries : WordTable -> IO (List (String, Int))
collectEntries tbl = do
  cap <- readIORef (capRef tbl)
  arr <- readIORef (arrRef tbl)
  go arr cap 0 []
  where
    go : IOArray (String, Int) -> Int -> Int -> List (String, Int) -> IO (List (String, Int))
    go arr cap i acc =
      if i >= cap
        then pure acc
        else do
          slot <- readArray arr i
          case slot of
            Just entry => go arr cap (i + 1) (entry :: acc)
            Nothing => go arr cap (i + 1) acc

isAsciiAlpha : Bits8 -> Bool
isAsciiAlpha b = (b >= 65 && b <= 90) || (b >= 97 && b <= 122)

toLowerByte : Bits8 -> Char
toLowerByte b =
  if b >= 65 && b <= 90
    then chr (cast {to=Int} b + 32)
    else chr (cast {to=Int} b)

scanBuffer : Buffer -> Int -> WordTable -> IO Int
scanBuffer buf len tbl = skipNonAlpha 0 0
  where
    scanWord : Int -> List Char -> Int -> IO Int
    skipNonAlpha : Int -> Int -> IO Int

    skipNonAlpha i total =
      if i >= len
        then pure total
        else do
          b <- getBits8 buf i
          if isAsciiAlpha b
            then scanWord (i + 1) [toLowerByte b] total
            else skipNonAlpha (i + 1) total

    scanWord i acc total =
      if i >= len
        then do
          incrementWord tbl (fastPack (reverse acc))
          pure (total + 1)
        else do
          b <- getBits8 buf i
          if isAsciiAlpha b
            then scanWord (i + 1) (toLowerByte b :: acc) total
            else do
              incrementWord tbl (fastPack (reverse acc))
              skipNonAlpha (i + 1) (total + 1)

compareEntry : (String, Int) -> (String, Int) -> Ordering
compareEntry (w1, c1) (w2, c2) =
  case compare c2 c1 of
    EQ => compare w1 w2
    ord => ord

export
wordFrequencies : Buffer -> Int -> Int -> IO (List (String, Int), Int, Int)
wordFrequencies buf len topN = do
  tbl <- newWordTable 4096
  total <- scanBuffer buf len tbl
  entries <- collectEntries tbl
  unique <- readIORef (sizeRef tbl)
  let sorted = sortBy compareEntry entries
  pure (take (cast {to=Nat} topN) sorted, total, unique)
