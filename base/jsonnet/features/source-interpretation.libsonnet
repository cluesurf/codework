// Evaluate directly from source with zero build artifacts written to disk:
// jsonnet -S source-interpretation.libsonnet -> prints Hello, Ada!
local hello(name) = 'Hello, ' + name + '!';

hello('Ada')
