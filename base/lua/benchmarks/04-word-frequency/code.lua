local M = {}

function M.count_words(raw)
  local counts = {}
  local total = 0
  local unique = 0

  for word in raw:gmatch("[A-Za-z]+") do
    local lw = word:lower()
    local c = counts[lw]
    if c then
      counts[lw] = c + 1
    else
      counts[lw] = 1
      unique = unique + 1
    end
    total = total + 1
  end

  local entries = {}
  local idx = 0
  for word, count in pairs(counts) do
    idx = idx + 1
    entries[idx] = { word, count }
  end

  table.sort(entries, function(a, b)
    if a[2] ~= b[2] then
      return a[2] > b[2]
    end
    return a[1] < b[1]
  end)

  return entries, total, unique
end

return M
