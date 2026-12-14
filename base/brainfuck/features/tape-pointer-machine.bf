Tape pointer machine computing ASCII 65 with minimal eight command set
++++++  Set cell 0 to 6
[  Loop while cell 0 is nonzero
  -  Decrement counter in cell 0
  >+++++++++++  Add 11 into cell 1
  <  Move tape pointer back to cell 0
]
>  Advance tape pointer to cell 1 holding 66
-  Decrement cell 1 to 65
.  Emit ASCII 65 (letter A)
