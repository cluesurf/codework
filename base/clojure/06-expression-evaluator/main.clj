(import '[java.io File]
        '[java.nio.charset StandardCharsets]
        '[java.nio.file Files]
        '[java.util Locale])
(require '[clojure.string :as str])

(defn eval-error [code]
  (ex-info code {:code code}))

(defn tokenize [^String line]
  (let [len (.length line)
        tokens (transient [])]
    (loop [i 0]
      (if (< i len)
        (let [ch (.charAt line i)]
          (cond
            (Character/isWhitespace ch)
            (recur (inc i))
            (or (= ch \() (= ch \)))
            (do
              (conj! tokens (if (= ch \() "(" ")"))
              (recur (inc i)))
            :else
            (let [end (loop [j i]
                        (if (and (< j len)
                                 (let [c (.charAt line j)]
                                   (and (not (Character/isWhitespace c))
                                        (not= c \()
                                        (not= c \)))))
                          (recur (inc j))
                          j))]
              (conj! tokens (.substring line i end))
              (recur end))))
        (persistent! tokens)))))

(defn ident? [tok]
  (boolean (re-matches #"[A-Za-z_][A-Za-z0-9_]*" tok)))

(defn number-token? [tok]
  (boolean (re-matches #"-?[0-9]+(?:\.[0-9]+)?" tok)))

(defn parse-expr [tokens pos]
  (let [cnt (count tokens)]
    (when (>= pos cnt)
      (throw (eval-error "syntax_error")))
    (let [tok (nth tokens pos)
          pos1 (inc pos)]
      (when (= tok ")")
        (throw (eval-error "syntax_error")))
      (if (not= tok "(")
        (cond
          (number-token? tok) [{:type :num :value (Double/parseDouble tok)} pos1]
          (ident? tok) [{:type :var :name tok} pos1]
          :else (throw (eval-error "syntax_error")))
        (do
          (when (or (>= pos1 cnt) (= (nth tokens pos1) ")"))
            (throw (eval-error "syntax_error")))
          (let [head (nth tokens pos1)
                pos2 (inc pos1)]
            (case head
              "let"
              (do
                (when (>= pos2 cnt)
                  (throw (eval-error "syntax_error")))
                (let [name (nth tokens pos2)]
                  (when-not (ident? name)
                    (throw (eval-error "syntax_error")))
                  (let [[val-expr pos3] (parse-expr tokens (inc pos2))
                        [body-expr pos4] (parse-expr tokens pos3)]
                    (when (or (>= pos4 cnt) (not= (nth tokens pos4) ")"))
                      (throw (eval-error "syntax_error")))
                    [{:type :let :name name :value val-expr :body body-expr} (inc pos4)])))
              "call"
              (do
                (when (>= pos2 cnt)
                  (throw (eval-error "syntax_error")))
                (let [name (nth tokens pos2)]
                  (when-not (ident? name)
                    (throw (eval-error "syntax_error")))
                  (loop [p (inc pos2)
                         args (transient [])]
                    (if (and (< p cnt) (not= (nth tokens p) ")"))
                      (let [[arg-expr next-p] (parse-expr tokens p)]
                        (recur next-p (conj! args arg-expr)))
                      (do
                        (when (or (>= p cnt) (not= (nth tokens p) ")"))
                          (throw (eval-error "syntax_error")))
                        [{:type :call :name name :args (persistent! args)} (inc p)])))))
              ("neg" "+" "-" "*" "/")
              (loop [p pos2
                     args (transient [])]
                (if (and (< p cnt) (not= (nth tokens p) ")"))
                  (let [[arg-expr next-p] (parse-expr tokens p)]
                    (recur next-p (conj! args arg-expr)))
                  (do
                    (when (or (>= p cnt) (not= (nth tokens p) ")"))
                      (throw (eval-error "syntax_error")))
                    (let [arg-vec (persistent! args)]
                      (if (= head "neg")
                        (do
                          (when (not= (count arg-vec) 1)
                            (throw (eval-error "arity_mismatch")))
                          [{:type :neg :expr (nth arg-vec 0)} (inc p)])
                        (do
                          (when (not= (count arg-vec) 2)
                            (throw (eval-error "arity_mismatch")))
                          [{:type :bin :op head :left (nth arg-vec 0) :right (nth arg-vec 1)} (inc p)]))))))
              (throw (eval-error "syntax_error")))))))))

(defn parse-line [tokens]
  (let [[expr next-pos] (parse-expr tokens 0)]
    (when (not= next-pos (count tokens))
      (throw (eval-error "syntax_error")))
    expr))

(defn eval-expr ^double [expr env]
  (case (:type expr)
    :num (double (:value expr))
    :var (let [name (:name expr)]
           (if (contains? env name)
             (double (get env name))
             (throw (eval-error "unbound_variable"))))
    :neg (- (eval-expr (:expr expr) env))
    :bin (let [l (eval-expr (:left expr) env)
               r (eval-expr (:right expr) env)
               op (:op expr)
               out (double
                     (case op
                       "+" (+ l r)
                       "-" (- l r)
                       "*" (* l r)
                       "/" (if (== r 0.0)
                             (throw (eval-error "division_by_zero"))
                             (/ l r))
                       (throw (eval-error "syntax_error"))))]
           (when-not (Double/isFinite out)
             (throw (eval-error "division_by_zero")))
           out)
    :let (let [v (eval-expr (:value expr) env)]
           (eval-expr (:body expr) (assoc env (:name expr) v)))
    :call (let [name (:name expr)
                expected (case name
                           "abs" 1
                           ("min" "max" "pow") 2
                           "clamp" 3
                           (throw (eval-error "unknown_function")))
                args (:args expr)]
            (when (not= (count args) expected)
              (throw (eval-error "arity_mismatch")))
            (let [vals (mapv #(eval-expr % env) args)
                  out (double
                        (case name
                          "abs" (Math/abs (double (nth vals 0)))
                          "min" (Math/min (double (nth vals 0)) (double (nth vals 1)))
                          "max" (Math/max (double (nth vals 0)) (double (nth vals 1)))
                          "pow" (Math/pow (double (nth vals 0)) (double (nth vals 1)))
                          "clamp" (Math/min (Math/max (double (nth vals 0)) (double (nth vals 1)))
                                            (double (nth vals 2)))
                          (throw (eval-error "unknown_function"))))]
              (when-not (Double/isFinite out)
                (throw (eval-error "division_by_zero")))
              out))
    (throw (eval-error "syntax_error"))))

(let [args (vec *command-line-args*)]
  (when (< (count args) 1)
    (binding [*out* *err*]
      (println "Usage: clojure -M main.clj <input_file>"))
    (System/exit 1))
  (let [lines (Files/readAllLines (.toPath (File. ^String (nth args 0))) StandardCharsets/UTF_8)
        out-lines (transient [])]
    (doseq [^String raw lines]
      (let [line (str/trim raw)]
        (when (and (not (str/blank? line)) (not (str/starts-with? line "#")))
          (let [result
                (try
                  (let [expr (parse-line (tokenize line))
                        val (eval-expr expr {})
                        normalized (if (< (Math/abs val) 1e-12) 0.0 val)]
                    (str "ok " (String/format Locale/US "%.6f" (object-array [(Double/valueOf normalized)]))))
                  (catch clojure.lang.ExceptionInfo e
                    (str "error " (or (:code (ex-data e)) "syntax_error")))
                  (catch Throwable _
                    "error syntax_error"))]
            (conj! out-lines result)))))
    (println (str/join "\n" (persistent! out-lines)))))
