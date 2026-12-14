from json_parser import parse as parse_json
from toml_parser import parse as parse_toml


fn main():
    # Both modules export `parse`; aliases keep them distinct in one scope.
    print(parse_json("{}"))
    print(parse_toml("a = 1"))
