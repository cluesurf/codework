USING: math math.complex math.functions prettyprint ;
IN: complex-numbers

CONSTANT: first-z C{ 3 4 }
CONSTANT: second-z C{ 1 -2 }

first-z second-z + .  ! C{ 4 2 }
first-z second-z * .  ! C{ 11 -2 }
first-z abs .         ! 5.0
