// go-jsonnet and C++ jsonnet compile source into VM instructions and run on
// the managed Jsonnet VM: jsonnet -S bytecode-virtual-machine.libsonnet
local hello(name) = 'Hello, ' + name + '!';

hello('Ada')
