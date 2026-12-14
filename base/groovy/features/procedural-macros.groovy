import org.codehaus.groovy.ast.*
import org.codehaus.groovy.ast.expr.FieldExpression
import org.codehaus.groovy.ast.stmt.ReturnStatement
import org.codehaus.groovy.control.CompilePhase
import org.codehaus.groovy.control.SourceUnit
import org.codehaus.groovy.transform.ASTTransformation
import org.codehaus.groovy.transform.GroovyASTTransformation
import static java.lang.reflect.Modifier.PUBLIC

@GroovyASTTransformation(phase = CompilePhase.CANONICALIZATION)
class MakeGettersTransformation implements ASTTransformation {
    @Override
    void visit(ASTNode[] nodes, SourceUnit source) {
        ClassNode target = (ClassNode) nodes[1]
        for (FieldNode field : target.fields) {
            String getterName = 'get' + field.name.capitalize()
            if (!target.hasDeclaredMethod(getterName, Parameter.EMPTY_ARRAY)) {
                def body = new ReturnStatement(new FieldExpression(field))
                target.addMethod(getterName, PUBLIC, field.type, Parameter.EMPTY_ARRAY, ClassNode.EMPTY_ARRAY, body)
            }
        }
    }
}

assert ASTTransformation.isAssignableFrom(MakeGettersTransformation)
println MakeGettersTransformation.simpleName
