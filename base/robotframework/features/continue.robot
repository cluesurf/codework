*** Variables ***
@{items}    ${3}    ${-1}    ${4}    ${-2}    ${5}

*** Test Cases ***
Skip Negatives With Continue
    ${total}=    Set Variable    ${0}
    FOR    ${x}    IN    @{items}
        IF    ${x} < 0
            CONTINUE
        END
        ${total}=    Evaluate    ${total} + ${x}
    END
    Should Be Equal As Integers    ${total}    12
