version 1.1

import "json_parser.wdl" as parse_json
import "toml_parser.wdl" as parse_toml

workflow parse_configs {
  input {
    File json_file
    File toml_file
  }
  call parse_json.parse as json_doc { input: source = json_file }
  call parse_toml.parse as toml_doc { input: source = toml_file }
  output {
    String json_out = json_doc.result
    String toml_out = toml_doc.result
  }
}
