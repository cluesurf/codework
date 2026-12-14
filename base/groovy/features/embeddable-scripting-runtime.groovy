import groovy.lang.Binding
import groovy.lang.GroovyShell

int hostRunScript(String source) {
    def binding = new Binding()
    def shell = new GroovyShell(binding)
    return shell.evaluate(source) as int
}

assert hostRunScript('return 6 * 7') == 42
println hostRunScript('return 6 * 7')
