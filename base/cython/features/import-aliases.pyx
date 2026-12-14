# cython: language_level=3
from json_parser import parse as parse_json
from toml_parser import parse as parse_toml


cpdef tuple parse_both():
    return (parse_json("{}"), parse_toml("a = 1"))
