module NestedBlockComments exposing (activeValue, sample)


activeValue : () -> Int
activeValue () =
    {- Outer block comment wrapping a disabled alternative:
       let
           {- Inner block comment around an older draft:
              draft = 10 + 20
           -}
           unused = 99
       in
       unused
    -}
    42


sample : Int
sample =
    activeValue ()
