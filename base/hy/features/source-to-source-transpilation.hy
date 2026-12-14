; Transpile Hy to readable Python source: hy2py greet.hy > greet.py
; Execute the emitted Python file: python3 greet.py
(defn #^ str greet [#^ str name]
  f"Hello, {name}!")

(when (= __name__ "__main__")
  (print (greet "Ada")))
