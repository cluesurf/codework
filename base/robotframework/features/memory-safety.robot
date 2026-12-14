*** Settings ***
Library    Collections

*** Test Cases ***
Safe Read Before Mutation
    @{values}=    Create List    ${10}    ${20}    ${30}
    @{slice}=    Get Slice From List    ${values}    0    3
    ${total}=    Evaluate    sum(${slice})
    Append To List    ${values}    ${40}
    Should Be Equal As Integers    ${total}    60
    Length Should Be    ${values}    4
