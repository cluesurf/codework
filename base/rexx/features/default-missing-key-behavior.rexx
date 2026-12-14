/* Assigning a stem root configures a default value for every missing key */
counts. = 0
words_list = "apple pear apple"

do index = 1 to words(words_list)
  term = word(words_list, index)
  counts.term = counts.term + 1
end

apple_key = "apple"
pear_key = "pear"
banana_key = "banana"
say "apple:" counts.apple_key "pear:" counts.pear_key "banana:" counts.banana_key
exit 0
