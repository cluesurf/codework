Hot arithmetic summation loop for JIT runtimes such as bfjit
Sums 1 through 100 in base 100 cells (hi in cell 5 and lo in cell 1) emitting 5050

>++++++++++[<++++++++++>>++++++++++<-]<  Initialize n = 100 and lo_rem = 100
[  Outer sum_step loop running while n is nonzero
  [  Hot inner loop targeted for dynamic native JIT compilation
    ->+  Decrement n and save copy in cell 1
    >-  Decrement lo_rem in cell 2
    >>+<<  Set carry flag in cell 4
    [->+>[-]<<]  If lo_rem is nonzero copy to tmp and clear flag
    >[-<+>]  Restore lo_rem from tmp
    >[->+<<++++++++++[<++++++++++>-]>]  On carry bump hi and reset lo_rem to 100
    <<<<  Return to n in cell 0
  ]
  >[-<+>]<-  Restore n from copy and decrement for next step
]

>>>>>>>++++++++++<<[->+>-[>+>>]>[+[-<+>]>+>>]<<<<<<]  Divmod 10 on hi (50)
++++++[>>>>++++++++<++++++++<<<-]>>>>.<.  Emit high pair 50
>[-]<[-]<[-]<[-]<  Clear hi scratch cells

<<++++++++++[<<++++++++++>>-]<<>[-<->]<  Compute lo = 100 minus lo_rem (50)
>>++++++++++<<[->+>-[>+>>]>[+[-<+>]>+>>]<<<<<<]  Divmod 10 on lo (50)
++++++[>>>>++++++++<++++++++<<<-]>>>>.<.  Emit low pair 50
<<<++++++++++.  Emit newline
