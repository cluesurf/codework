--!strict
local quoted = [=[she said "it's #ok#"]=]
local nested = [==[contains [=[inner brackets]=] verbatim]==]

assert(#quoted == 20)
print(quoted)
print(#quoted)
print(nested)
