/* RETURN exits a routine immediately upon finding the first match */
say first_even("1 3 8 10")
say first_even("1 3 5")
exit 0

first_even: procedure
  parse arg numbers
  do index = 1 to words(numbers)
    candidate = word(numbers, index)
    if candidate // 2 = 0 then return candidate
  end
  return -1
