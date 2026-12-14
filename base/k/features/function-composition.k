increment:{x+1}
square:{x*x}

/ Right-to-left direct composition and reusable higher-order composer.
compose:{[outer;inner] {[f;g;value] f g value}[outer;inner]}
squareAfterInc:compose[square;increment]

squareAfterInc 4     / 25
square increment 4   / 25
