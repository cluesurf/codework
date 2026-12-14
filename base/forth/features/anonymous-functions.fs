\ Compile an anonymous :NONAME word embedding the captured step literal
variable captured-step

: make-adder ( step -- xt )
  captured-step !
  :noname
    captured-step @ postpone literal
    postpone +
  postpone ; ;

5 make-adder constant add-five
7 add-five execute . cr \ 12

10 make-adder constant add-ten
3 add-ten execute . cr  \ 13
