(setv binary 0b101010)
(setv octal 0o52)
(setv hexadecimal 0x2A)

(assert (= binary octal hexadecimal 42))
(print binary octal hexadecimal) ; => 42 42 42
