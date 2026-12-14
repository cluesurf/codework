*** Test Cases ***
Runtime Value Type Tags
    ${slot}=    Set Variable    ${10}
    ${sum}=    Evaluate    ${slot} + 5
    Should Be Equal As Integers    ${sum}    15
    ${slot}=    Set Variable    ten
    ${len}=    Get Length    ${slot}
    Should Be Equal As Integers    ${len}    3
