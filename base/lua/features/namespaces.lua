local csv = {}
function csv.format(values)
  return table.concat(values, ",")
end

local tsv = {}
function tsv.format(values)
  return table.concat(values, "\t")
end

local function main()
  print(csv.format({ "a", "b" }))
  print(tsv.format({ "a", "b" }))
end

main()
