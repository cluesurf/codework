@groovy.transform.SourceURI
URI sourceUri

def code = new GroovyShell().parse(new File(new File(sourceUri).parentFile, 'code.groovy'))
println code.greeting()
