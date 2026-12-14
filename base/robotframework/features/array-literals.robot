*** Variables ***
@{primes}    ${2}    ${3}    ${5}    ${7}    ${11}

*** Test Cases ***
Inspect List Literal
    ${length}=    Get Length    ${primes}
    ${first}=    Set Variable    ${primes}[0]
    ${last}=    Set Variable    ${primes}[-1]
    Should Be Equal As Integers    ${length}    5
    Should Be Equal As Integers    ${first}    2
    Should Be Equal As Integers    ${last}    11
