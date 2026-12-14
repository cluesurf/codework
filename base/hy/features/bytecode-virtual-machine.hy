; Compile to portable CPython bytecode (.pyc): hyc hello.hy
; Execute on the CPython bytecode VM: python3 __pycache__/hello.cpython-312.pyc
(defn hello []
  (print "Hello, Ada!"))

(when (= __name__ "__main__")
  (hello))
