parsePositive := method(text,
    value := text asNumber
    if(value isNan or value <= 0,
        Exception raise("expected positive number: " .. text)
    )
    value
)

safePositive := method(text,
    result := 0
    error := try(result = parsePositive(text))
    error catch(Exception, result = 0)
    result
)

safePositive("12") println // 12
safePositive("-4") println // 0
