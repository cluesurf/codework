⍝ Constructors validate inputs and initialize derived fields at creation time.
:Class Rectangle
  :Field Public width
  :Field Public height
  :Field Public area

  ∇ Make (w h)
    :Access Public
    :Implements Constructor
    :If (w ≤ 0) ∨ (h ≤ 0)
      ⎕SIGNAL 11
    :EndIf
    width ← w
    height ← h
    area ← w × h
  ∇
:EndClass

rect ← ⎕NEW Rectangle (3 6)   ⍝ width=3, height=6, area=18
⍝ ⎕NEW Rectangle (¯1 4) signals DOMAIN ERROR (11)
