terra halvings(n : int) : int
    var count = 0
    while n > 1 do
        n = n / 2
        count = count + 1
    end
    return count
end

print(halvings(1), halvings(16))
