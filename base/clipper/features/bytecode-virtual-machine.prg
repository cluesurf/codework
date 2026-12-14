// Emit portable p-code bytecode: harbour -gh hello.prg
// Execute on the managed VM:     hbrun hello.hrb
PROCEDURE Main()
   OutStd( "Hello, Ada!" + Chr( 10 ) )
   RETURN
