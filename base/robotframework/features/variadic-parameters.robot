*** Keywords ***
Sum All
    [Arguments]    @{values}
    ${total}=    Set Variable    ${0}
    FOR    ${v}    IN    @{values}
        ${total}=    Evaluate    ${total} + ${v}
    END
    RETURN    ${total}

*** Test Cases ***
Sum Variadic Values
    ${total}=    Sum All    ${1}    ${2}    ${3}    ${4}
    Should Be Equal As Integers    ${total}    10
