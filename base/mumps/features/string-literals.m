; MUMPS string literals use double quotes, escape embedded quotes as "",
; and append control characters such as line feed via $CHAR(10).
MAKEGREETING()
 NEW GREETING
 SET GREETING="Hello, ""world"""_$CHAR(10)
 QUIT GREETING

MAIN
 NEW GREETING
 SET GREETING=$$MAKEGREETING()
 WRITE GREETING
 WRITE "length=",$LENGTH(GREETING),! ; 15
 WRITE "last_ascii=",$ASCII(GREETING,$LENGTH(GREETING)),! ; 10
 QUIT
