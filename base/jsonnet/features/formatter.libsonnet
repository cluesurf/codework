// Format into canonical Jsonnet style: jsonnetfmt -i formatter.libsonnet
local greet(name) =
  'Hello, ' + name + '!';

{
  greet:: greet,
  message: greet('Ada'),   // "Hello, Ada!"
}
