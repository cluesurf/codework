# Transpile GAP source into C via gac -C greet.g
Greet := function(name)
    if not IsString(name) then
        Error("name must be a string");
    fi;
    return Concatenation("Hello, ", name, "!");
end;

Print(Greet("Ada"), "\n");
