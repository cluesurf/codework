(def from-binary 2r101010)
(def from-octal 8r52)
(def from-hex 0x2A)

(assert (= from-binary from-octal from-hex 42))
(js/console.log from-binary from-octal from-hex)
