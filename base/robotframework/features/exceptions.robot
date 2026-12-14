*** Keywords ***
Parse Positive
    [Arguments]    ${text}
    ${val}=    Convert To Integer    ${text}
    IF    ${val} <= 0
        Fail    Non-positive input: ${text}
    END
    RETURN    ${val}

Safe Parse Positive
    [Arguments]    ${text}
    TRY
        ${val}=    Parse Positive    ${text}
        RETURN    ${val}
    EXCEPT
        RETURN    ${0}
    END

*** Test Cases ***
Catch Failure With Fallback
    ${bad}=    Safe Parse Positive    -4
    ${good}=    Safe Parse Positive    12
    Should Be Equal As Integers    ${bad}    0
    Should Be Equal As Integers    ${good}    12
