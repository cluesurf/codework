(let [mask-a 2r1100
      mask-b 2r1010
      and-val (bit-and mask-a mask-b)
      or-val (bit-or mask-a mask-b)
      xor-val (bit-xor mask-a mask-b)
      not-val (bit-and (bit-not mask-a) 2r1111)]
  (assert (= [and-val or-val xor-val not-val] [8 14 6 3])))
