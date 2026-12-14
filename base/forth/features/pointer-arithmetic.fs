create values 10 , 20 , 30 , 40 ,

\ Scale offsets by CELLS to index elements and compute pointer differences
: demo-pointer-math ( -- elem diff )
  values
  dup 2 cells + @
  swap dup 3 cells + swap -
  1 cells / ;

demo-pointer-math
swap ." *(ptr+2)=" . ." diff=" . cr \ *(ptr+2)=30 diff=3
