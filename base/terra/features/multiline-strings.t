local address = [[Line 1
Line 2]]

terra getAddress() : rawstring
    return [address]
end

print(getAddress())
