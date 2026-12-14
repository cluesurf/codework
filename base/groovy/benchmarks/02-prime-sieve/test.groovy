@groovy.transform.SourceURI
URI sourceUri

def code = new GroovyShell().parse(new File(new File(sourceUri).parentFile, 'code.groovy'))
int limit = args.length > 0 ? Integer.parseInt(args[0]) : 1000000
def res = code.sieve(limit)
println "${res.count} ${res.lastPrime} ${res.sum}"
