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

-- Omitting closeHandle or calling it twice fails linear typechecking:
-- leaked handle = "forgot to close"
-- doubleClose handle = closeHandle handle ++ closeHandle handle

closedOnce :: String
closedOnce = withHandle (openHandle "journal.log")
