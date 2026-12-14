NB. J numeric literal suffixes fix exact representation directly at the literal site.
small =: 16bff        NB. 255 as integer
wide =: 1000x         NB. extended-precision integer (type 64)
ratio =: 1r2          NB. exact rational 1/2 (type 128)
complex_val =: 3j4    NB. complex number (type 16)

types =: (3!:0 small) , (3!:0 wide) , (3!:0 ratio) , (3!:0 complex_val)
sizes =: (7!:5 <'small') , (7!:5 <'wide') , (7!:5 <'ratio')
ok =: (small = 255) *. (wide = 1000) *. (ratio = 0.5)
