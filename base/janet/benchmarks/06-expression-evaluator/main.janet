(def number-peg (peg/compile '(* (opt "-") (some :d) (opt (* "." (some :d))) -1)))
(def ident-peg (peg/compile '(* (+ :a "_") (any (+ :w "_")) -1)))

(defn eval-fail [kind]
  (error @{:eval-error kind}))

(defn finite? [x]
  (and (= x x) (= (- x x) 0)))

(defn is-space? [b]
  (or (= b 32) (= b 9) (= b 10) (= b 13)))

(defn tokenize [line]
  (def tokens @[])
  (def len (length line))
  (var i 0)
  (while (< i len)
    (def ch (line i))
    (cond
      (is-space? ch)
      (++ i)

      (or (= ch 40) (= ch 41))
      (do
        (array/push tokens (string/from-bytes ch))
        (++ i))

      (do
        (def start i)
        (while (and (< i len)
                    (not (is-space? (line i)))
                    (not= (line i) 40)
                    (not= (line i) 41))
          (++ i))
        (array/push tokens (string/slice line start i)))))
  tokens)

(defn parse-sexp [line]
  (def tokens (tokenize line))
  (def n (length tokens))
  (var pos 0)

  (var parse-expr nil)
  (set parse-expr
    (fn []
      (when (>= pos n) (eval-fail "syntax_error"))
      (def tok (tokens pos))
      (++ pos)
      (when (= tok ")") (eval-fail "syntax_error"))
      (if (not= tok "(")
        (cond
          (peg/match number-peg tok) [:num (scan-number tok)]
          (peg/match ident-peg tok) [:var tok]
          (eval-fail "syntax_error"))
        (do
          (when (or (>= pos n) (= (tokens pos) ")"))
            (eval-fail "syntax_error"))
          (def head (tokens pos))
          (++ pos)
          (cond
            (= head "let")
            (do
              (when (>= pos n) (eval-fail "syntax_error"))
              (def name (tokens pos))
              (++ pos)
              (unless (peg/match ident-peg name) (eval-fail "syntax_error"))
              (def val-expr (parse-expr))
              (def body-expr (parse-expr))
              (when (or (>= pos n) (not= (tokens pos) ")"))
                (eval-fail "syntax_error"))
              (++ pos)
              [:let name val-expr body-expr])

            (= head "call")
            (do
              (when (>= pos n) (eval-fail "syntax_error"))
              (def name (tokens pos))
              (++ pos)
              (unless (peg/match ident-peg name) (eval-fail "syntax_error"))
              (def args @[])
              (while (and (< pos n) (not= (tokens pos) ")"))
                (array/push args (parse-expr)))
              (when (or (>= pos n) (not= (tokens pos) ")"))
                (eval-fail "syntax_error"))
              (++ pos)
              [:call name args])

            (or (= head "neg") (= head "+") (= head "-") (= head "*") (= head "/"))
            (do
              (def args @[])
              (while (and (< pos n) (not= (tokens pos) ")"))
                (array/push args (parse-expr)))
              (when (or (>= pos n) (not= (tokens pos) ")"))
                (eval-fail "syntax_error"))
              (++ pos)
              (if (= head "neg")
                (do
                  (when (not= (length args) 1) (eval-fail "arity_mismatch"))
                  [:neg (args 0)])
                (do
                  (when (not= (length args) 2) (eval-fail "arity_mismatch"))
                  [:bin head (args 0) (args 1)])))

            (eval-fail "syntax_error"))))

  (def expr (parse-expr))
  (when (not= pos n) (eval-fail "syntax_error"))
  expr)

(defn eval-expr [expr env]
  (case (expr 0)
    :num (expr 1)
    :var (let [v (get env (expr 1))]
           (if (nil? v) (eval-fail "unbound_variable") v))
    :neg (- (eval-expr (expr 1) env))
    :bin (let [op (expr 1)
               l (eval-expr (expr 2) env)
               r (eval-expr (expr 3) env)
               out (case op
                     "+" (+ l r)
                     "-" (- l r)
                     "*" (* l r)
                     "/" (if (= r 0) (eval-fail "division_by_zero") (/ l r)))]
           (unless (finite? out) (eval-fail "division_by_zero"))
           out)
    :let (let [val (eval-expr (expr 2) env)
               child (table/clone env)]
           (put child (expr 1) val)
           (eval-expr (expr 3) child))
    :call (let [name (expr 1)
                args (expr 2)
                expected (case name
                           "abs" 1
                           "min" 2
                           "max" 2
                           "pow" 2
                           "clamp" 3
                           nil)]
            (when (nil? expected) (eval-fail "unknown_function"))
            (when (not= (length args) expected) (eval-fail "arity_mismatch"))
            (def vals (map |(eval-expr $ env) args))
            (def out (case name
                       "abs" (math/abs (vals 0))
                       "min" (min (vals 0) (vals 1))
                       "max" (max (vals 0) (vals 1))
                       "pow" (math/pow (vals 0) (vals 1))
                       "clamp" (min (max (vals 0) (vals 1)) (vals 2))))
            (unless (finite? out) (eval-fail "division_by_zero"))
            out)))

(defn main [& args]
  (def input-path (get args 1))
  (unless input-path
    (eprint "Usage: janet main.janet <input_file>")
    (os/exit 1))
  (each raw (string/split "\n" (slurp input-path))
    (def line (string/trim raw))
    (when (and (> (length line) 0) (not (string/has-prefix? "#" line)))
      (try
        (do
          (def expr (parse-sexp line))
          (def val (eval-expr expr @{}))
          (def norm (if (< (math/abs val) 1e-12) 0.0 val))
          (print (string/format "ok %.6f" norm)))
        ([err]
          (if (and (dictionary? err) (err :eval-error))
            (print (string "error " (err :eval-error)))
            (print "error syntax_error")))))))
