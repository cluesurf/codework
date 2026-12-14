; MUMPS uses ** for exponentiation with strict left-to-right binary evaluation,
; while unary minus binds directly to its operand before **.
MAIN
 NEW RIGHTASSOC,LEFTASSOC,NEGBASESQ,NEGPOWER,POW34
 SET RIGHTASSOC=2**(3**2)
 SET LEFTASSOC=2**3**2
 SET NEGBASESQ=-2**2
 SET NEGPOWER=-(2**2)
 SET POW34=3**4
 WRITE "2**(3**2)=",RIGHTASSOC,! ; 512
 WRITE "2**3**2=",LEFTASSOC,! ; 64
 WRITE "-2**2=",NEGBASESQ,! ; 4
 WRITE "-(2**2)=",NEGPOWER,! ; -4
 WRITE "3**4=",POW34,! ; 81
 QUIT
