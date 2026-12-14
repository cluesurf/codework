\ CREATE ... DOES> builds defining words with custom runtime behavior
: adder ( offset "name" -- )
  create ,
  does> ( n pfa -- n+offset )
    @ + ;

5 adder plus5

10 plus5 . cr \ 15
2 plus5 . cr  \ 7
