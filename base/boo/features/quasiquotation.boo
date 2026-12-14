import Boo.Lang.Compiler.Ast

# Quasiquotation [| expr |] keeps '*' and 'x' literal while splicing scale = 3.
def buildScaledForm(scale as int) as Expression:
    return [| $scale * x |]

form = buildScaledForm(3)
print(form.ToCodeString())  # (3 * x)

# Inside a compiled macro assembly, expanding the quoted form with x = 5 yields 15:
# macro scaleByThree:
#     scale = 3
#     return [| result = $scale * x |]
