/ Lambdas without an explicit [params] header receive implicit positional x, y, z.
shifted:{x+5}'10 20 30                / 15 25 35
product:{x*y}/2 3 4                   / 24

pairs:(("b";2);("a";1);("c";3))
sorted:pairs@<{x 0}'pairs             / (("a";1);("b";2);("c";3))
(shifted;product;sorted)
