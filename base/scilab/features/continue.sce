items = [3, -1, 4, -2, 5];
total = 0;
for value = items
    if value < 0 then
        continue;
    end
    total = total + value;
end
disp(total); // 12
