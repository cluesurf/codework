import importlib


def format_value(kind: str, value: int) -> str:
    module_name = "formatters.json" if kind == "json" else "formatters.yaml"
    formatter = importlib.import_module(module_name)
    return formatter.render(value)


# At runtime:
# format_value("json", 7) -> "7"
# format_value("yaml", 7) -> "7\n"
