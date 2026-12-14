global count = 2
local scores "10 20"
global meta_active = 1

local score_len : word count `scores'
local total = $count + `score_len'
display `total'
