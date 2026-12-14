# Embedded MindScript program evaluated by a host runtime API:
#   interp := mindscript.NewInterpreter()
#   value, _ := interp.EvalSource("return(6 * 7)")
let evaluate = fun() -> Int do
  return(6 * 7)
end

print(evaluate())
