// jsonnet-language-server provides hover diagnostics and go-to-definition
// for local functions and imported .libsonnet templates.
local greet(name) =
  'Hello, ' + name + '!';

{
  greet:: greet,
  sample: greet('Ada'),
}
