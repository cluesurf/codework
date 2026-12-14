⍝ :Interface declares a method contract implemented by concrete classes.
:Interface Greeter
  ∇ msg ← Greet name
  ∇
:EndInterface

:Class FriendlyGreeter : Greeter
  ∇ msg ← Greet name
    :Access Public
    :Implements Method Greeter.Greet
    msg ← 'Hello, ', name, '!'
  ∇
:EndClass

greeter ← ⎕NEW FriendlyGreeter
greeting ← greeter.Greet 'Ada'   ⍝ 'Hello, Ada!'
