use ./json_parser json
use ./toml_parser toml

var parse-json~ = $json:parse~
var parse-toml~ = $toml:parse~

put (parse-json '{"ok":true}') (parse-toml 'ok = true')
