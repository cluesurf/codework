*** Keywords ***
Halvings
    [Arguments]    ${n}
    ${count}=    Set Variable    ${0}
    WHILE    ${n} > 1
        ${n}=    Evaluate    ${n} // 2
        ${count}=    Evaluate    ${count} + 1
    END
    RETURN    ${count}

*** Test Cases ***
Verify Pretest While Loop
    ${zero}=    Halvings    ${1}
    ${three}=    Halvings    ${8}
    Should Be Equal As Integers    ${zero}    0
    Should Be Equal As Integers    ${three}    3
