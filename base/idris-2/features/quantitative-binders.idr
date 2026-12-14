module QuantitativeBinders

data FileHandle : Type where
  MkHandle : FileHandle

closeHandle : (1 handle : FileHandle) -> ()
closeHandle MkHandle = ()

consumeWithTag : (0 tag : Type) -> (1 handle : FileHandle) -> (label : String) -> String
consumeWithTag _ handle label =
  case closeHandle handle of
    () => label ++ "-" ++ label

taggedLog : String
taggedLog = consumeWithTag Int MkHandle "log"
