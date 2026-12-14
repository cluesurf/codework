# Named modules isolate identically named exports under separate namespace paths.
csv := module()
    export Format := proc(items::list(string))
        return StringTools:-Join(items, ",");
    end proc;
end module:

tsv := module()
    export Format := proc(items::list(string))
        return StringTools:-Join(items, "\t");
    end proc;
end module:

print(csv:-Format(["a", "b"])); # "a,b"
print(tsv:-Format(["a", "b"])); # "a\tb"
