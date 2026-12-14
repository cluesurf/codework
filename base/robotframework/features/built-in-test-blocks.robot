*** Keywords ***
Add
    [Arguments]    ${a}    ${b}
    ${sum}=    Evaluate    ${a} + ${b}
    RETURN    ${sum}

*** Test Cases ***
Add Returns Sum Of Two Integers
    ${result}=    Add    ${2}    ${3}
    Should Be Equal As Integers    ${result}    5
