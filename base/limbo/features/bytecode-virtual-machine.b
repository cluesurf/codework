# Compile with: limbo hello.b -> emits portable hello.dis bytecode for Dis VM
implement Hello;
include "sys.m";
sys: Sys;
include "draw.m";

Hello: module {
    init: fn(nil: ref Draw->Context, argv: list of string);
};

init(nil: ref Draw->Context, nil: list of string) {
    sys = load Sys Sys->PATH;
    sys->print("Hello, Ada!\n");
}
