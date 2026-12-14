\ Whitespace separates tokens in Forth, so hyphens stay inside word names
: compute-net-total ( gross-amount discount-amount -- net-total )
  {: gross-amount discount-amount :}
  gross-amount discount-amount - ;

100 15 compute-net-total . cr \ 85
40 0 compute-net-total . cr   \ 40
