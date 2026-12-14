Increment operator on tape cells showing postfix and prefix semantics
Cell 0 counter / cell 1 before / cell 2 after / cell 3 scratch / cell 4 space

+++++  Initialize counter to 5 in cell 0

[->+>>+<<<]>>>[-<<<+>>>]<<<  Copy old counter 5 into before (cell 1)
+  Postfix increment bumps counter from 5 to 6

+  Prefix increment bumps counter from 6 to 7
[->>+>+<<<]>>>[-<<<+>>>]<<<  Copy new counter 7 into after (cell 2)

>>>++++++  Add ASCII 48 to counter / before / after and build space 32
[
  <<<++++++++  Add 48 to cell 0
  >++++++++  Add 48 to cell 1
  >++++++++  Add 48 to cell 2
  >>+++++  Build space 30 in cell 4
  <-  Decrement loop counter in cell 3
]
>++  Finish space 32 in cell 4

<<<.  Emit before (5)
>>>.  Emit space
<<.  Emit after (7)
>>.  Emit space
<<<<.  Emit final counter (7)
>>>++++++++++.  Emit newline
