import Boo.Lang.Compiler.Ast

# Context.GetUniqueName creates a fresh local isolated from caller variables named temp.
macro swap:
    left = swap.Arguments[0]
    right = swap.Arguments[1]
    freshTemp = ReferenceExpression(Context.GetUniqueName("temp"))
    return [|
        $freshTemp = $left
        $left = $right
        $right = $freshTemp
    |]

# Consumer usage (referencing the compiled macro assembly):
# temp = 10
# other = 25
# swap temp, other  # exchanges cleanly: temp == 25, other == 10
