# Capture unevaluated call AST as text and also evaluate it
(de labelExpr Expr
   (let Ast (car Expr)
      (pack (sym Ast) " = " (eval Ast)) ) )

(prinl (labelExpr (+ 2 3)))
(bye)
