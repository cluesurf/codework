# The native in operator tests whether an element belongs to a list or set.
IsAllowedRole := proc(role::string)
    return evalb(role in ["admin", "editor", "viewer"]);
end proc:

print(IsAllowedRole("editor")); # true
print(IsAllowedRole("guest"));  # false
