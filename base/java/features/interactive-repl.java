import jdk.jshell.JShell;

// Interactive REPL command: jshell
public class InteractiveRepl {
    public static void main(String[] args) {
        try (JShell shell = JShell.create()) {
            shell.eval("int x = 21;");
            var events = shell.eval("x * 2");
            System.out.println(events.getFirst().value());
        }
    }
}
