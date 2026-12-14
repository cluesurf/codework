WebAssembly compilation target using linear memory tape via bf2wasm
Cell 0 holds a (20) and result (42) / cell 1 holds b (22)

>>++++++++++  Set multiplier 10 in cell 2
[
  <<++  Add 20 to cell 0 (argument a)
  >++  Add 20 to cell 1 (argument b base)
  >-  Decrement loop counter
]
<++  Finish argument b = 22 in cell 1

[-<+>]<  Compute add(20 and 22) into cell 0 yielding 42
[->>+>+<<<]>>>[-<<<+>>>]<  Copy 42 to cell 2 while keeping 42 in cell 0

>>++++++++++<<  Load divisor 10 into cell 4
[->+>-[>+>>]>[+[-<+>]>+>>]<<<<<<]  Divide 42 by 10 into tens (cell 6) and ones (cell 5)
++++++[>>>>++++++++<++++++++<<<-]  Convert tens and ones digits to ASCII
>>>>.  Emit 4
<.  Emit 2
<<<++++++++++.  Emit newline
