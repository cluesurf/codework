# Compile to portable Janet bytecode image: janet -c hello.janet hello.jimage
# Execute image on the Janet bytecode VM:   janet -i hello.jimage
(defn greet [name]
  (string "Hello, " name "!"))

(def image-bytes (make-image (curenv)))
(def restored-environment (load-image image-bytes))
(def restored-greet (get-in restored-environment ['greet :value]))

(print (restored-greet "Ada")) # Hello, Ada!
