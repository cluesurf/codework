// groovy-language-server reports hover signatures and go-to-definition
// for statically typed and dynamic Groovy declarations in LSP editors.
import groovy.transform.CompileStatic

@CompileStatic
String greet(String name) {
    return "Hello, ${name}!"
}

assert greet('Ada') == 'Hello, Ada!'
println greet('Ada')
