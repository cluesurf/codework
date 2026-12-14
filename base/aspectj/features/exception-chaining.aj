public class ExceptionChaining {
    static class ParseError extends Exception {
        ParseError(String message) { super(message); }
    }
    static class ConfigError extends Exception {
        ConfigError(String message, Throwable cause) { super(message, cause); }
    }

    static int parseIntStrict(String text) throws ParseError {
        try {
            return Integer.parseInt(text);
        } catch (NumberFormatException error) {
            throw new ParseError("Invalid integer: " + text);
        }
    }

    public static int loadConfigPort(String text) throws ConfigError {
        try {
            return parseIntStrict(text);
        } catch (ParseError error) {
            throw new ConfigError("Failed to load config port", error);
        }
    }
}
