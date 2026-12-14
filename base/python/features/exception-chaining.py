class ParseError(ValueError):
    """Raised when port text cannot be parsed."""


class ConfigError(RuntimeError):
    """Raised when configuration loading fails."""


def load_config_port(text: str) -> int:
    try:
        return int(text)
    except ValueError as err:
        raise ConfigError(f"invalid port: {text}") from ParseError(str(err))


print(load_config_port("8080"))
try:
    load_config_port("abc")
except ConfigError as error:
    print(type(error).__name__, "<-", type(error.__cause__).__name__)
