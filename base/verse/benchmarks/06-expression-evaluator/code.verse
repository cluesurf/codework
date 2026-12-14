eval_outcome := struct:
    Ok : logic = false
    Value : float = 0.0
    ErrorTag : string = ""

expr_node := class:
    Kind : string = "number"
    NumberValue : float = 0.0
    Text : string = ""
    Left : ?expr_node = false
    Right : ?expr_node = false
    Arguments : []expr_node = array{}

Tokenize(Source : string) : []string =
    var Tokens : []string = array{}
    var Current : string = ""
    for (Ch : Source):
        if (Ch = ' ' or Ch = '\t' or Ch = '\r' or Ch = '\n'):
            if (Current.Length > 0):
                set Tokens += array{Current}
                set Current = ""
        else if (Ch = '(' or Ch = ')'):
            if (Current.Length > 0):
                set Tokens += array{Current}
                set Current = ""
            set Tokens += array{"{Ch}"}
        else:
            set Current += "{Ch}"
    if (Current.Length > 0):
        set Tokens += array{Current}
    Tokens

EvalNode(Node : expr_node, Environment : [string]float) : eval_outcome =
    if (Node.Kind = "number"):
        return eval_outcome{Ok := true, Value := Node.NumberValue}
    if (Node.Kind = "variable"):
        if (Bound := Environment[Node.Text]):
            return eval_outcome{Ok := true, Value := Bound}
        return eval_outcome{Ok := false, ErrorTag := "unbound_variable"}
    if (Node.Kind = "negate"):
        if (Inner := Node.Left?):
            Outcome := EvalNode(Inner, Environment)
            if (Outcome.Ok?):
                return eval_outcome{Ok := true, Value := -Outcome.Value}
            return Outcome
        return eval_outcome{Ok := false, ErrorTag := "syntax_error"}
    if (Node.Kind = "binary"):
        if (LeftNode := Node.Left?, RightNode := Node.Right?):
            LeftOut := EvalNode(LeftNode, Environment)
            if (not LeftOut.Ok?):
                return LeftOut
            RightOut := EvalNode(RightNode, Environment)
            if (not RightOut.Ok?):
                return RightOut
            if (Node.Text = "+"):
                return eval_outcome{Ok := true, Value := LeftOut.Value + RightOut.Value}
            if (Node.Text = "-"):
                return eval_outcome{Ok := true, Value := LeftOut.Value - RightOut.Value}
            if (Node.Text = "*"):
                return eval_outcome{Ok := true, Value := LeftOut.Value * RightOut.Value}
            if (Node.Text = "/"):
                if (RightOut.Value = 0.0):
                    return eval_outcome{Ok := false, ErrorTag := "division_by_zero"}
                return eval_outcome{Ok := true, Value := LeftOut.Value / RightOut.Value}
        return eval_outcome{Ok := false, ErrorTag := "syntax_error"}
    if (Node.Kind = "let"):
        if (ValueNode := Node.Left?, BodyNode := Node.Right?):
            Bound := EvalNode(ValueNode, Environment)
            if (not Bound.Ok?):
                return Bound
            var NextEnvironment : [string]float = Environment
            if (set NextEnvironment[Node.Text] = Bound.Value) {}
            return EvalNode(BodyNode, NextEnvironment)
        return eval_outcome{Ok := false, ErrorTag := "syntax_error"}
    if (Node.Kind = "call"):
        var Values : []float = array{}
        for (Argument : Node.Arguments):
            Evaluated := EvalNode(Argument, Environment)
            if (not Evaluated.Ok?):
                return Evaluated
            set Values += array{Evaluated.Value}
        if (Node.Text = "abs"):
            if (Values.Length <> 1): return eval_outcome{Ok := false, ErrorTag := "arity_mismatch"}
            if (X := Values[0]): return eval_outcome{Ok := true, Value := Abs(X)}
        if (Node.Text = "min"):
            if (Values.Length <> 2): return eval_outcome{Ok := false, ErrorTag := "arity_mismatch"}
            if (A := Values[0], B := Values[1]): return eval_outcome{Ok := true, Value := Min(A, B)}
        if (Node.Text = "max"):
            if (Values.Length <> 2): return eval_outcome{Ok := false, ErrorTag := "arity_mismatch"}
            if (A := Values[0], B := Values[1]): return eval_outcome{Ok := true, Value := Max(A, B)}
        if (Node.Text = "pow"):
            if (Values.Length <> 2): return eval_outcome{Ok := false, ErrorTag := "arity_mismatch"}
            if (A := Values[0], B := Values[1]): return eval_outcome{Ok := true, Value := Pow(A, B)}
        if (Node.Text = "clamp"):
            if (Values.Length <> 3): return eval_outcome{Ok := false, ErrorTag := "arity_mismatch"}
            if (X := Values[0], Lo := Values[1], Hi := Values[2]):
                return eval_outcome{Ok := true, Value := Min(Max(X, Lo), Hi)}
        return eval_outcome{Ok := false, ErrorTag := "unknown_function"}
    eval_outcome{Ok := false, ErrorTag := "syntax_error"}
