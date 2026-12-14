Pretest loop halvings(n) counting iterations while n exceeds 1
Cell 0 count / cell 1 n / cell 2 odd / cell 3 tmp / cell 4 half

>++++++++++++++++  Set n to 16 in cell 1
-  Test n greater than 1 before entering loop
[  Pretest loop runs 4 times for n = 16
  +  Restore n
  <+>  Increment halving count in cell 0
  [->>+<[->->+<<]>[-<+>]<<]  Divide n by 2 into cell 4
  >[-]  Clear odd parity flag in cell 2
  >>[-<<<+>>>]<<<  Move half back into cell 1
  -  Prepare next pretest check
]
>++++++[<<++++++++>>-]<<.  Emit count 4 as ASCII digit
[-]>>++++[>++++++++<-]>.[-]  Clear count and emit space

<<+  Set n to 1 in cell 1
-  Pretest check yields 0 so loop body never executes
[
  +<+>[->>+<[->->+<<]>[-<+>]<<]>[-]>>[-<<<+>>>]<<<-
]
>++++++[<<++++++++>>-]<<.  Emit count 0 as ASCII digit
>++++++++++.  Emit newline
