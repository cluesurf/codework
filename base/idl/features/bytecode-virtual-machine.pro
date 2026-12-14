PRO hello
  COMPILE_OPT idl2
  PRINT, 'Hello, Ada!'
END

; Compile routine bytecode into a portable XDR .sav artifact and run in IDL VM:
;   SAVE, /ROUTINES, FILENAME='hello.sav'
;   idlrt -vm=hello.sav
hello
END
