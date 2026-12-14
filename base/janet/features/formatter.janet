# Official Janet formatter from `spork/fmt` (jpm install spork).
(import spork/fmt)

(def unformatted
  "(defn greet   [name]\n(string \"Hello, \"  name \"!\"))\n")

(def formatted (fmt/format unformatted))

(print formatted)
