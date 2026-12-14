set elements to {10, 20, 30, 40, 50}
set middleSlice to items 2 thru 4 of elements
set total to 0
repeat with v in middleSlice
    set total to total + v
end repeat
return total
