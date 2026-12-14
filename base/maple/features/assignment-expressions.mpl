# Embedded assignment binds word_len directly inside the if condition.
CountLongWords := proc(words::list(string))
    local count, word, word_len;
    count := 0;
    for word in words do
        if (word_len := length(word)) > 3 then
            count := count + 1;
        end if;
    end do;
    return count;
end proc:

print(CountLongWords(["cat", "apple", "dog", "banana"])); # 2
print(CountLongWords(["a", "to", "be"]));                 # 0
