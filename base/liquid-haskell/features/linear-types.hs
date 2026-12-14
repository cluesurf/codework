{-# LANGUAGE GADTs #-}
{-# LANGUAGE LinearTypes #-}

module LinearTypes (FileHandle, openHandle, closeHandle, withHandle) where

data FileHandle where
  FileHandle :: String -> FileHandle

openHandle :: String -> FileHandle
openHandle = FileHandle

closeHandle :: FileHandle %1 -> String
closeHandle (FileHandle path) = "closed " ++ path

withHandle :: FileHandle %1 -> String
withHandle handle = closeHandle handle

-- Dropping or closing a linear FileHandle twice fails type checking:
-- leaked handle = "forgot to close"
-- doubleClose handle = closeHandle handle ++ closeHandle handle

main :: IO ()
main = putStrLn (withHandle (openHandle "notes.txt"))
