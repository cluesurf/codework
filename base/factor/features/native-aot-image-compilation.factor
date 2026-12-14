USING: io ;
IN: native-aot-image-compilation

: hello ( -- )
    "Hello, Ada!" print ;

MAIN: hello

! Compile ahead of time into a standalone native executable via tools.deploy:
! factor -e='USING: tools.deploy ; "native-aot-image-compilation" deploy'
! ./native-aot-image-compilation -> prints "Hello, Ada!" without an external VM
