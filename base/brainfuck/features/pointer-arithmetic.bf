Pointer arithmetic over contiguous 4 cell array values = 10 20 30 40
Cell 0 sentinel / cells 1 to 4 array / cells 5 to 10 scratch

>>>>>++++++++++[<<<<+>++>+++>++++>-]  Fill cells 1 to 4 with 10 20 30 40
<<<<  Set ptr to address of values(0) at cell 1
>>  Advance pointer by 2 elements to values(2) = 30
[->>+>+<<<]>>[-<<+>>]>  Copy 30 to cell 6 while keeping cell 3 intact

>>++++++++++<<  Load divisor 10 into cell 8
[->+>-[>+>>]>[+[-<+>]>+>>]<<<<<<]  Split 30 into tens (cell 10) and ones (cell 9)
++++++[>>>>++++++++<++++++++<<<-]  Add ASCII 48 to tens and ones
>>>>.<.  Emit 30
>[-]<[-]<[-]<[-]<  Clear divmod scratch cells
++++[>++++++++<-]>.[-]  Emit space

<<<<<<  Return ptr to values(0) at cell 1
[-]  Mark ptr base with zero sentinel
>>>  Advance pointer by 3 elements to ptr plus 3 at cell 4
[[-]>+[-<+>]<<]>  Walk back to ptr counting element difference into cell 2
>>++++++[<<++++++++>>-]<<.  Emit pointer difference 3
>++++++++++.  Emit newline
