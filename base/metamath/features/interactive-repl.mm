$( Interactive Metamath CLI session commands:
   MM> read repl-demo.mm
   MM> show statement x-val
   MM> prove double-x
   MM-PA> assign 1 mul-21-2
   MM-PA> show proof $)
$c int |- = * x 2 21 42 $.

x-val $a |- x = 21 $.
mul-21-2 $a |- ( x * 2 ) = 42 $.
double-x $p |- ( x * 2 ) = 42 $= mul-21-2 $.
