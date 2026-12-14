; Structural unification over nested compound terms
(SETQ env
  (UNIFY (QUOTE (pair ?x (node 3 ?y)))
         (QUOTE (pair 10 (node ?z 20)))))

(LIST (CDR (ASSOC '?x env))
      (CDR (ASSOC '?y env))
      (CDR (ASSOC '?z env))) ; => (10 20 3)
