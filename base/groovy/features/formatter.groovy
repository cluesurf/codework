// Format deterministically with: npm-groovy-lint --format formatter.groovy
// or Gradle Spotless with the Groovy Greclipse formatter.
String greet(String name) {
    return "Hello, ${name}!"
}

assert greet('Ada') == 'Hello, Ada!'
println greet('Ada')
