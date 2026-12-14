load("//parsers:json_parser.bzl", parse_json = "parse")
load("//parsers:toml_parser.bzl", parse_toml = "parse")

def parse_both():
    return (parse_json("{}"), parse_toml("a = 1"))
