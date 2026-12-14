\ Postfix evaluation pushes operands before applying each trailing operator
: compute-scaled ( a b factor -- result )
  >r + r> * ;

3 4 + 5 * . cr            \ 35
3 4 5 compute-scaled . cr \ 35
2 6 3 compute-scaled . cr \ 24
