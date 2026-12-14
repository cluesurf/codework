/* COMPILE emits portable r-code (.r) bytecode executed by the ABL Virtual Machine (AVM) */
OUTPUT TO "hello.p".
PUT UNFORMATTED 'PUT UNFORMATTED "Hello, Ada!" SKIP.' SKIP.
OUTPUT CLOSE.

COMPILE "hello.p" SAVE.
RUN "hello.r". /* Executes portable r-code on the AVM -> Hello, Ada! */
