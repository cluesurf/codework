# Nested procedures capture local variables from their enclosing source definition.
MakeAdder := proc()
    local base, AddBase;
    base := 10;
    AddBase := proc(x::numeric)
        return x + base;
    end proc;
    return AddBase;
end proc:

AddBase := MakeAdder():

Caller := proc(x::numeric)
    local base;
    base := 100;
    return AddBase(x);
end proc:

print(Caller(5)); # 15
