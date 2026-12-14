(setv raw-path r"C:\users\ada\notes.txt")

(assert (= (len raw-path) 22))
(assert (in "\\users\\" raw-path))
(print raw-path)        ; => C:\users\ada\notes.txt
(print (repr raw-path)) ; => 'C:\\users\\ada\\notes.txt'
