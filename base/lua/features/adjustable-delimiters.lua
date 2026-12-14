local quoted = [=[she said "it's #ok#"]=]
local nested = [==[keeps ]=] and "it's #ok#" verbatim]==]

assert(#quoted == 20)

print(quoted)
print(#quoted)
print(nested)
