;; Fennel parses hexadecimal literals natively; binary and octal use `tonumber`.
(local binary (tonumber "101010" 2))
(local octal (tonumber "52" 8))
(local hexadecimal 0x2A)

(print binary octal hexadecimal (= binary octal hexadecimal 42))
