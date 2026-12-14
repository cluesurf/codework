// Compile to portable JVM bytecode: javac bytecode-virtual-machine.java
// Verify JML specs statically:      openjml --esc bytecode-virtual-machine.java
// Run on the JVM:                   java BytecodeVirtualMachine
class BytecodeVirtualMachine {
    //@ requires name != null;
    //@ ensures \result.equals("Hello, " + name + "!");
    //@ pure
    static String greet(String name) {
        return "Hello, " + name + "!";
    }

    public static void main(String[] args) {
        System.out.println(greet("Ada"));
    }
}
