(def greeting "Hello, \"world\"\n")

(assert (= (count greeting) 15))
(assert (= (last greeting) "\n"))
(js/console.log greeting)
