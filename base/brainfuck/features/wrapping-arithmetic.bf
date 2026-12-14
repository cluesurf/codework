Wrapping unsigned 8 bit arithmetic modulo 256
Cell 0 computes 250 plus 10 = 4 / cell 2 computes 2 minus 5 = 253

>++++++++++[<+++++++++++++++++++++++++>-]  Initialize cell 0 to 250
++++++++++[-<+>]<  Add 10 into cell 0 wrapping modulo 256 to 4

>>++  Initialize cell 2 to 2
>+++++[-<->]<  Subtract 5 from cell 2 wrapping modulo 256 to 253

<++++++[<++++++++>-]<.  Add ASCII 48 to cell 0 and emit 4
[-]++++[>++++++++<-]>.[-]  Clear cell 0 and emit space

>  Move to cell 2 holding 253
>>++++++++++<<  Load divisor 10 into cell 4
[->+>-[>+>>]>[+[-<+>]>+>>]<<<<<<]  Split 253 into quotient 25 (cell 6) and ones 3 (cell 5)
>>>>  Move to cell 6 holding 25
>>++++++++++<<  Load divisor 10 into cell 8
[->+>-[>+>>]>[+[-<+>]>+>>]<<<<<<]  Split 25 into hundreds 2 (cell 10) and tens 5 (cell 9)

++++++[>>>>++++++++<++++++++<<<<++++++++>-]  Add ASCII 48 to all three digits
>>>>.  Emit hundreds digit 2
<.  Emit tens digit 5
<<<<.  Emit ones digit 3
>++++++++++.  Emit newline
