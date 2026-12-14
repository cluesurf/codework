import groovy.transform.InheritConstructors

@InheritConstructors class ParseError extends RuntimeException {}
@InheritConstructors class ConfigError extends RuntimeException {}

int parseStrictInt(String text) {
    try {
        return Integer.parseInt(text)
    } catch (NumberFormatException ignored) {
        throw new ParseError("invalid integer: ${text}")
    }
}

int loadConfigPort(String text) {
    try {
        return parseStrictInt(text)
    } catch (ParseError cause) {
        throw new ConfigError("failed to load port from '${text}'", cause)
    }
}

assert loadConfigPort('8080') == 8080
try {
    loadConfigPort('abc')
} catch (ConfigError error) {
    assert error.cause instanceof ParseError
    println "${error.message} -> ${error.cause.message}"
}
