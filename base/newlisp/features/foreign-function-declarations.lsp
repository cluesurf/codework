(set 'libc (if (= ostype "OSX") "libc.dylib" "libc.so.6"))
(import libc "abs" "int" "int")

(println (abs -42))
(println (abs 17))
