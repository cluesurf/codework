# Jump straight to :cleanup with unconditional branch b on failure
/ok1=false/b cleanup
s/$/ step1=ok/
/ok2=false/b cleanup
s/$/ step2=ok/
:cleanup
s/$/ cleanup=done/
