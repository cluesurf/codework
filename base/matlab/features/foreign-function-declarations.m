% loadlibrary binds C shared library declarations from a header; calllib invokes them
if ~libisloaded("libc")
    loadlibrary("libc.so.6", "stdlib.h", "alias", "libc");
end

posFromNeg = calllib("libc", "abs", int32(-42));
posFromPos = calllib("libc", "abs", int32(17));
unloadlibrary("libc");

assert(posFromNeg == 42);
assert(posFromPos == 17);
