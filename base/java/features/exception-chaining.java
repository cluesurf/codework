public class ExceptionChaining {
    static class ConfigError extends RuntimeException {
        ConfigError(String message, Throwable cause) { super(message, cause); }
    }

    static int loadConfigPort(String text) {
        try {
            return Integer.parseInt(text);
        } catch (NumberFormatException parseError) {
            throw new ConfigError("invalid port config", parseError);
        }
    }

    public static void main(String[] args) {
        System.out.println(loadConfigPort("8080"));
        try {
            loadConfigPort("abc");
        } catch (ConfigError error) {
            System.out.println(error.getMessage() + " <- " + error.getCause().getClass().getSimpleName());
        }
    }
}
