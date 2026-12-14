IsUser := value -> IsRecord(value) and IsBound(value.name) and IsString(value.name);

GreetMaybe := function(x)
    if IsUser(x) then
        return Concatenation("Hello, ", x.name);
    fi;
    return "Hello, guest";
end;

Print(GreetMaybe(rec(name := "Ada")), "\n");
Print(GreetMaybe(42), "\n");
