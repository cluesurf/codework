local greeting = `"Hello, "world""' + char(10)
local ends_newline = (substr(`"`greeting'"', -1, 1) == char(10))
local char_count = strlen(`"`greeting'"')
display `ends_newline' " " `char_count'
