public class ErrorPropagation {
    sealed interface Result<T, E> permits Ok, Err {}
    record Ok<T, E>(T value) implements Result<T, E> {}
    record Err<T, E>(E error) implements Result<T, E> {}

    static Result<Integer, String> parsePort(String raw) {
        try {
            return new Ok<>(Integer.parseInt(raw));
        } catch (NumberFormatException error) {
            return new Err<>("invalid port");
        }
    }

    static Result<Integer, String> checkPrivileged(int port) {
        return port < 1024 ? new Err<>("privileged port") : new Ok<>(port);
    }

    static Result<Integer, String> openPort(String raw) {
        return switch (parsePort(raw)) {
            case Ok(Integer port) -> checkPrivileged(port);
            case Err(String error) -> new Err<>(error);
        };
    }

    public static void main(String[] args) {
        System.out.println(openPort("8080"));
        System.out.println(openPort("80"));
    }
}
