Zero initialization by default across the entire tape
Cells 0 to 3 hold Metrics fields count / ratio / active / label untouched
Every cell starts at 0 deterministically before execution begins

>>>>++++++  Set ASCII offset loop counter in cell 4 to 6
[
  <<<<++++++++  Add 48 to untouched count in cell 0
  >++++++++  Add 48 to untouched ratio in cell 1
  >++++++++  Add 48 to untouched active in cell 2
  >>>+++++  Build space 30 in cell 5
  >+++++  Build quote 30 in cell 6
  <<-  Decrement loop counter in cell 4
]
>++  Finish space 32 in cell 5
>++++  Finish double quote 34 in cell 6
>++++++++++  Set newline 10 in cell 7

<<<<<<<.  Emit default count 0
>>>>>.  Emit space
<<<<.  Emit default ratio 0
>>>>.  Emit space
<<<.  Emit default active 0
>>>.  Emit space
>.  Emit opening quote
<<<[.]  Read default NUL terminated label in cell 3 (emits empty string)
>>>.  Emit closing quote
>.  Emit newline
