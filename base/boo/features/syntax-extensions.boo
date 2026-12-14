import Boo.Lang.Compiler.Ast

# Macro statement extension adding a `repeat N:` block construct to the grammar.
macro repeat:
    count = repeat.Arguments[0]
    iteration = ReferenceExpression(Context.GetUniqueName("iteration"))
    return [|
        for $iteration in range($count):
            $(repeat.Body)
    |]

# Consumer usage (referencing the compiled macro assembly):
# total = 0
# repeat 3:
#     total += 1  # total == 3
# repeat 0:
#     total += 1  # total unchanged
