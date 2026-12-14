*** Test Cases ***
Mutable Variable Assignment
    ${score}=    Set Variable    ${10}
    ${score}=    Evaluate    ${score} + 15
    ${score}=    Set Variable    ${40}
    Should Be Equal As Integers    ${score}    40
