using { /UnrealEngine.com/Temporary/Diagnostics }

RunExpressionEvaluator() : void =
    ClampCall := expr_node{
        Kind := "call"
        Text := "clamp"
        Arguments := array{
            expr_node{Kind := "number", NumberValue := 15.0}
            expr_node{Kind := "number", NumberValue := 0.0}
            expr_node{Kind := "number", NumberValue := 12.0}
        }
    }
    Sample := expr_node{
        Kind := "let"
        Text := "x"
        Left := option{expr_node{Kind := "number", NumberValue := 10.0}}
        Right := option{
            expr_node{
                Kind := "binary"
                Text := "+"
                Left := option{expr_node{Kind := "variable", Text := "x"}}
                Right := option{ClampCall}
            }
        }
    }
    Outcome := EvalNode(Sample, map{})
    if (Outcome.Ok?):
        Print("ok {Outcome.Value}")
    else:
        Print("error {Outcome.ErrorTag}")
