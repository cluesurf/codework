; Invoke newLISP's embeddable C shared library entry point newlispEvalStr
(set 'lib (if (= ostype "OSX") "libnewlisp.dylib" "libnewlisp.so"))
(import lib "newlispEvalStr" "char*" "char*")

(set 'output (get-string (newlispEvalStr "(* 6 7)")))
(println (int output))
