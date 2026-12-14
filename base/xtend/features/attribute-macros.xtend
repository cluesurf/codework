import java.lang.annotation.ElementType
import java.lang.annotation.Target
import org.eclipse.xtend.lib.macro.AbstractMethodProcessor
import org.eclipse.xtend.lib.macro.Active
import org.eclipse.xtend.lib.macro.TransformationContext
import org.eclipse.xtend.lib.macro.declaration.MutableMethodDeclaration
import org.eclipse.xtend.lib.macro.declaration.Visibility

@Target(ElementType.METHOD)
@Active(DoubleResultProcessor)
annotation DoubleResult {}

class DoubleResultProcessor extends AbstractMethodProcessor {
    override doTransform(MutableMethodDeclaration method, extension TransformationContext context) {
        val helperName = "_" + method.simpleName
        method.declaringType.addMethod(helperName) [
            visibility = Visibility.PRIVATE
            returnType = method.returnType
            for (parameter : method.parameters) {
                addParameter(parameter.simpleName, parameter.type)
            }
            body = method.body
        ]
        val arguments = method.parameters.map[simpleName].join(", ")
        method.body = '''return 2 * «helperName»(«arguments»);'''
    }
}

class Arithmetic {
    @DoubleResult
    def int add(int a, int b) {
        a + b
    }

    def static void main(String[] args) {
        val arithmetic = new Arithmetic
        println(arithmetic.add(3, 4)) // 14
        println(arithmetic.add(5, 0)) // 10
    }
}
