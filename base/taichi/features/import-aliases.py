from json_parser import parse as parse_json
from toml_parser import parse as parse_toml
import taichi as ti

ti.init(arch=ti.cpu)

json_doc = parse_json('{"count": 3}')
toml_doc = parse_toml('count = 3')
print(json_doc, toml_doc)
