local C = terralib.includec("stdio.h")

local describe = terralib.overloadedfunction("describe", {
    terra(buf : rawstring, value : int)
        C.sprintf(buf, "int: %d", value)
    end,
    terra(buf : rawstring, value : rawstring)
        C.sprintf(buf, "text: %s", value)
    end,
    terra(buf : rawstring, first : int, second : int)
        C.sprintf(buf, "pair: %d", first + second)
    end
})

terra demo()
    var buf : int8[64]
    describe(buf, 7); C.puts(buf)
    describe(buf, "ok"); C.puts(buf)
    describe(buf, 3, 4); C.puts(buf)
end
demo()
