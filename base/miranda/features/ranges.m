|| Stepped arithmetic dot-dot ranges generate bounded progressions lazily
stepped :: [num]
stepped = [2, 4..10]

total :: num
total = sum stepped
