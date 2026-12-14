@groovy.transform.SourceURI
URI sourceUri

def code = new GroovyShell().parse(new File(new File(sourceUri).parentFile, 'code.groovy'))
int requested = args.length > 0 ? Integer.parseInt(args[0]) : 14
println code.runTrees(requested)
