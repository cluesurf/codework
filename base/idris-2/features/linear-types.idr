module LinearTypes

data FileHandle : Type where
  MkHandle : (path : String) -> FileHandle

openHandle : String -> (1 use : (1 handle : FileHandle) -> a) -> a
openHandle path use = use (MkHandle path)

closeHandle : (1 handle : FileHandle) -> String
closeHandle (MkHandle path) = "closed " ++ path

withHandle : String
withHandle = openHandle "notes.txt" closeHandle

-- Dropping `handle` or calling `closeHandle` twice fails linearity checking.
