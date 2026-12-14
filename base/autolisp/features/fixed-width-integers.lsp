; AutoLISP uses 32-bit/64-bit signed INT and 64-bit IEEE-754 REAL
(setq small 127)              ; fits 8-bit signed (1 byte)
(setq port 65535)             ; fits 16-bit unsigned (2 bytes)
(setq counter 1000000000000.0) ; 64-bit IEEE-754 numeric storage (8 bytes)

(princ (list (list small 1) (list port 2) (list counter 8)))
