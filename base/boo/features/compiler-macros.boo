import Boo.Lang.Compiler.Ast
import Boo.Lang.Compiler.Steps

def square(value as int) as int:
    return value * value

# Extensible compiler step that folds constant square(literal) calls at compile time.
class FoldSquareStep(AbstractTransformerCompilerStep):
    override def Run():
        Visit(CompileUnit)

    override def OnMethodInvocationExpression(node as MethodInvocationExpression):
        if node.Target.ToString() == "square" and node.Arguments.Count == 1:
            literal = node.Arguments[0] as IntegerLiteralExpression
            if literal is not null:
                ReplaceCurrentNode(IntegerLiteralExpression(literal.Value * literal.Value))

# With FoldSquareStep registered, square(6) folds to 36 while runtime calls invoke square.
runtimeFive = 5
print(square(6))            # 36
print(square(runtimeFive))  # 25
