local c_abs = terralib.externfunction("abs", {int32} -> int32)

terra demoAbs() : {int32, int32}
    return c_abs(-42), c_abs(17)
end

print(demoAbs())
