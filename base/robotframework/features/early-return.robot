*** Keywords ***
First Even
    [Arguments]    @{nums}
    FOR    ${n}    IN    @{nums}
        IF    ${n} % 2 == 0
            RETURN    ${n}
        END
    END
    RETURN    ${-1}

*** Test Cases ***
Return Immediately On First Even
    ${found}=    First Even    ${3}    ${7}    ${4}    ${6}
    ${none}=    First Even    ${1}    ${5}
    Should Be Equal As Integers    ${found}    4
    Should Be Equal As Integers    ${none}    -1
