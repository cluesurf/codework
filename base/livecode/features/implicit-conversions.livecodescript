-- LiveCode implicitly converts between numeric values and formatted text
function walkDistance pMeters
   return (pMeters + 0) & "m"
end walkDistance

function demoWalk
   return walkDistance(5) -- "5m"
end demoWalk
