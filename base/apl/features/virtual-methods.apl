⍝ Overridable base methods dispatch dynamically to each subclass override.
:Class Animal
  ∇ s ← Sound
    :Access Public Overridable
    s ← 'silent'
  ∇
:EndClass

:Class Dog : Animal
  ∇ s ← Sound
    :Access Public Override
    s ← 'woof'
  ∇
:EndClass

:Class Cat : Animal
  ∇ s ← Sound
    :Access Public Override
    s ← 'meow'
  ∇
:EndClass

animals ← (⎕NEW Dog) (⎕NEW Cat)
sounds ← {⍵.Sound}¨ animals   ⍝ 'woof' 'meow'
