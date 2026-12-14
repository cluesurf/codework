on walkDistance(metersValue)
    -- AppleScript coerces numeric values implicitly when concatenated with text
    return ("" & metersValue) & "m"
end walkDistance

return walkDistance(5)
