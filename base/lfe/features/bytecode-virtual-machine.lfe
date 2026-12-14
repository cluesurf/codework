;; Compile to portable BEAM bytecode (.beam) and execute on the BEAM VM:
;; lfec bytecode-virtual-machine.lfe
;; lfe -noshell -s bytecode-virtual-machine hello -s init stop
(defmodule bytecode-virtual-machine
  (export (hello 0)))

(defun hello ()
  (io:format "Hello, Ada!~n"))
