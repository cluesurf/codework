// Import specs bind local aliases so packages exporting identical names never collide.
package demo

import (
	parseJson "example.com/json_parser"
	parseToml "example.com/toml_parser"
)

jsonResult: (parseJson.parse & {input: "{}"}).status
tomlResult: (parseToml.parse & {input: "a = 1"}).status
