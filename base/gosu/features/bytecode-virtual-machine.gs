// Compile to portable JVM bytecode (.class) and run on the managed JVM:
// gosuc Hello.gs
// gosu -e 'print(Hello.greet("Ada"))'
class Hello {
  static function greet(name : String) : String {
    return "Hello, ${name}!"
  }
}

print(Hello.greet("Ada"))
