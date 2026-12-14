(fn tokenize [source]
  (local tokens [])
  (local source-length (length source))
  (var index 1)
  (while (<= index source-length)
    (local ch (string.sub source index index))
    (if (string.match ch "%s")
        (set index (+ index 1))
        (or (= ch "(") (= ch ")"))
        (do
          (table.insert tokens ch)
          (set index (+ index 1)))
        (do
          (var end index)
          (while (and (<= end source-length)
                      (not (string.match (string.sub source end end) "[%s()]")))
            (set end (+ end 1)))
          (table.insert tokens (string.sub source index (- end 1)))
          (set index end))))
  tokens)

(fn is-identifier [token]
  (not= (string.match token "^[A-Za-z_][A-Za-z0-9_]*$") nil))

(fn is-number [token]
  (or (not= (string.match token "^%-?%d+$") nil)
      (not= (string.match token "^%-?%d+%.%d+$") nil)))

(fn parse-expression [tokens state]
  (when (> state.position (length tokens))
    (error {:tag "syntax_error"}))
  (local token (. tokens state.position))
  (set state.position (+ state.position 1))
  (when (= token ")")
    (error {:tag "syntax_error"}))
  (if (~= token "(")
      (if (is-number token)
          {:kind :number :value (tonumber token)}
          (is-identifier token)
          {:kind :variable :name token}
          (error {:tag "syntax_error"}))
      (do
        (when (or (> state.position (length tokens)) (= (. tokens state.position) ")"))
          (error {:tag "syntax_error"}))
        (local head (. tokens state.position))
        (set state.position (+ state.position 1))
        (if (= head "let")
            (do
              (when (> state.position (length tokens))
                (error {:tag "syntax_error"}))
              (local name (. tokens state.position))
              (set state.position (+ state.position 1))
              (when (not (is-identifier name))
                (error {:tag "syntax_error"}))
              (local value-expr (parse-expression tokens state))
              (local body-expr (parse-expression tokens state))
              (when (or (> state.position (length tokens)) (~= (. tokens state.position) ")"))
                (error {:tag "syntax_error"}))
              (set state.position (+ state.position 1))
              {:kind :let : name :value value-expr :body body-expr})
            (= head "call")
            (do
              (when (> state.position (length tokens))
                (error {:tag "syntax_error"}))
              (local name (. tokens state.position))
              (set state.position (+ state.position 1))
              (when (not (is-identifier name))
                (error {:tag "syntax_error"}))
              (local arguments [])
              (while (and (<= state.position (length tokens)) (~= (. tokens state.position) ")"))
                (table.insert arguments (parse-expression tokens state)))
              (when (or (> state.position (length tokens)) (~= (. tokens state.position) ")"))
                (error {:tag "syntax_error"}))
              (set state.position (+ state.position 1))
              {:kind :call : name : arguments})
            (or (= head "neg") (= head "+") (= head "-") (= head "*") (= head "/"))
            (do
              (local arguments [])
              (while (and (<= state.position (length tokens)) (~= (. tokens state.position) ")"))
                (table.insert arguments (parse-expression tokens state)))
              (when (or (> state.position (length tokens)) (~= (. tokens state.position) ")"))
                (error {:tag "syntax_error"}))
              (set state.position (+ state.position 1))
              (if (= head "neg")
                  (do
                    (when (~= (length arguments) 1)
                      (error {:tag "arity_mismatch"}))
                    {:kind :negate :operand (. arguments 1)})
                  (do
                    (when (~= (length arguments) 2)
                      (error {:tag "arity_mismatch"}))
                    {:kind :binary :operator head :left (. arguments 1) :right (. arguments 2)})))
            (error {:tag "syntax_error"})))))

(fn is-finite [value]
  (and (= value value) (~= value math.huge) (~= value (- math.huge))))

(fn eval-node [node environment]
  (match node
    {:kind :number : value} value
    {:kind :variable : name}
    (let [bound (. environment name)]
      (when (= bound nil)
        (error {:tag "unbound_variable"}))
      bound)
    {:kind :negate : operand} (- (eval-node operand environment))
    {:kind :binary : operator : left : right}
    (let [left-value (eval-node left environment)
          right-value (eval-node right environment)
          result (if (= operator "+") (+ left-value right-value)
                     (= operator "-") (- left-value right-value)
                     (= operator "*") (* left-value right-value)
                     (do
                       (when (= right-value 0)
                         (error {:tag "division_by_zero"}))
                       (/ left-value right-value)))]
      (when (not (is-finite result))
        (error {:tag "division_by_zero"}))
      result)
    {:kind :let : name : value : body}
    (let [bound (eval-node value environment)
          next-env {}]
      (each [k v (pairs environment)]
        (tset next-env k v))
      (tset next-env name bound)
      (eval-node body next-env))
    {:kind :call : name : arguments}
    (let [values []]
      (each [_ argument (ipairs arguments)]
        (table.insert values (eval-node argument environment)))
      (local result
        (if (= name "abs")
            (do (when (~= (length values) 1) (error {:tag "arity_mismatch"}))
                (math.abs (. values 1)))
            (= name "min")
            (do (when (~= (length values) 2) (error {:tag "arity_mismatch"}))
                (math.min (. values 1) (. values 2)))
            (= name "max")
            (do (when (~= (length values) 2) (error {:tag "arity_mismatch"}))
                (math.max (. values 1) (. values 2)))
            (= name "pow")
            (do (when (~= (length values) 2) (error {:tag "arity_mismatch"}))
                (^ (. values 1) (. values 2)))
            (= name "clamp")
            (do (when (~= (length values) 3) (error {:tag "arity_mismatch"}))
                (math.min (math.max (. values 1) (. values 2)) (. values 3)))
            (error {:tag "unknown_function"})))
      (when (not (is-finite result))
        (error {:tag "division_by_zero"}))
      result)))

(fn evaluate-line [line]
  (local (ok value)
    (pcall (fn []
             (local tokens (tokenize line))
             (local state {:position 1})
             (local ast (parse-expression tokens state))
             (when (<= state.position (length tokens))
               (error {:tag "syntax_error"}))
             (eval-node ast {}))))
  (if ok
      (values true value)
      (values false (or (and (= (type value) "table") value.tag) "syntax_error"))))

{: evaluate-line}
