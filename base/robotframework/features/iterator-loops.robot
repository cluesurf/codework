*** Variables ***
@{words}    ant    bear    cat

*** Test Cases ***
Sum Word Lengths Via For In
    ${total}=    Set Variable    ${0}
    FOR    ${word}    IN    @{words}
        ${len}=    Get Length    ${word}
        ${total}=    Evaluate    ${total} + ${len}
    END
    Should Be Equal As Integers    ${total}    10
