module WorldToken

data World : Type where
  MkWorld : World

data WorldResult : Type -> Type where
  Step : (value : a) -> (1 nextWorld : World) -> WorldResult a

writeLine : String -> (1 w : World) -> WorldResult String
writeLine message MkWorld = Step message MkWorld

greetWorld : (1 world0 : World) -> WorldResult String
greetWorld world0 =
  case writeLine "hello" world0 of
    Step output world1 => Step output world1
