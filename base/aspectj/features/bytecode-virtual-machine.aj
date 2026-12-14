// Compile with `ajc HelloBytecode.aj` to JVM .class bytecode and run on `java HelloBytecode`
public class HelloBytecode {
    static String greeting() {
        return "Hello";
    }

    public static void main(String[] args) {
        System.out.println(greeting());
    }
}

aspect GreetAda {
    String around(): execution(static String HelloBytecode.greeting()) {
        return proceed() + ", Ada!";
    }
}
