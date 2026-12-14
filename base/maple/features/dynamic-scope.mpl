# Variables prefixed with _Env resolve from the active dynamic caller frame.
_EnvScale := 2:

Scaled := proc(value::numeric)
    return value * _EnvScale;
end proc:

WithScaleTen := proc(value::numeric)
    _EnvScale := 10;
    return Scaled(value);
end proc:

print(Scaled(4));       # 8
print(WithScaleTen(4)); # 40
print(Scaled(4));       # 8
