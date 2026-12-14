(set 'mask-a 0b1100)
(set 'mask-b 0b1010)

(println (& mask-a mask-b))
(println (| mask-a mask-b))
(println (^ mask-a mask-b))
(println (& (~ mask-a) 0b1111))
