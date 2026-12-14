<#import "json_parser.ftl" as jsonMod>
<#import "toml_parser.ftl" as tomlMod>
<#assign parse_json = jsonMod.parse>
<#assign parse_toml = tomlMod.parse>
${parse_json(jsonText)}
${parse_toml(tomlText)}
