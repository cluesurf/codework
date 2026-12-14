import groovy.transform.CompileStatic
import org.codehaus.groovy.runtime.typehandling.GroovyCastException

def loadRaw(boolean flag) {
    return flag ? 21 : 'bad'
}

@CompileStatic
int doubleCount(int n) {
    return n * 2
}

assert doubleCount(loadRaw(true)) == 42
try {
    doubleCount(loadRaw(false))
    assert false
} catch (MissingMethodException | GroovyCastException error) {
    println "boundary rejected: ${error.class.simpleName}"
}
