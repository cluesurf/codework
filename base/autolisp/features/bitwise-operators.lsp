(setq mask-a 12) ; 0b1100
(setq mask-b 10) ; 0b1010

(setq bit-and (logand mask-a mask-b))          ; 8  (0b1000)
(setq bit-or  (logior mask-a mask-b))          ; 14 (0b1110)
(setq bit-xor (boole 6 mask-a mask-b))         ; 6  (0b0110)
(setq bit-not (logand (~ mask-a) 15))          ; 3  (0b0011)
(princ (list bit-and bit-or bit-xor bit-not))
