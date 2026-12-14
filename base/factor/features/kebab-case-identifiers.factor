USING: math prettyprint ;
IN: kebab-case-identifiers

! Hyphens inside words are ordinary identifier characters; `-` alone subtracts
: compute-net-total ( gross-amount discount-amount -- net-total )
    - ;

100 15 compute-net-total .  ! 85
40 0 compute-net-total .    ! 40
