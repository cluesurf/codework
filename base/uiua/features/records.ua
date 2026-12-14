# Uiua data definitions (~) declare named fields with generated constructors and accessors.
┌─╴Book
  ~ {Title Pages}
  Summary ← |1.1 $"_ (_ pages)" ⊃Title Pages
└─╴

Classic ← Book~New "SICP" 657
Text ← Book~Summary Classic

⍤ "unexpected summary" ≍ "SICP (657 pages)" Text
&p Text
