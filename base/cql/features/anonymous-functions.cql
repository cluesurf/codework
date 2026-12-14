typeside ClosureTy = literal {
  imports sql
  java_functions
    applyAdder : Integer, Integer -> Integer = "
      java.util.function.IntUnaryOperator addStep = x -> x + input[0];
      return addStep.applyAsInt(input[1]);
    "
}

schema S = literal : ClosureTy {
  entities Calc
  attributes out : Calc -> Integer
}

instance I = literal : S {
  generators c : Calc
  equations c.out = applyAdder(5, 7)
}
