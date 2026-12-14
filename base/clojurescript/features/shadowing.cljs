(let [value "42"
      value (js/parseInt value 10)
      value (* value 2)]
  (assert (= value 84))
  (js/console.log value))
