# Modules are first-class values that can be chosen at runtime and dispatched via :-.
DecCodec := module()
    export Encode := proc(n::integer)
        return sprintf("%d", n);
    end proc;
end module:

HexCodec := module()
    export Encode := proc(n::integer)
        return sprintf("%x", n);
    end proc;
end module:

RunCodec := proc(use_hex::truefalse, value::integer)
    local codec;
    codec := `if`(use_hex, HexCodec, DecCodec);
    return codec:-Encode(value);
end proc:

print(RunCodec(false, 255)); # "255"
print(RunCodec(true, 255));  # "ff"
