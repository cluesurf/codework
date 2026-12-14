*** Settings ***
Library    Collections

*** Keywords ***
Run With Cleanup
    [Arguments]    ${shouldFail}    ${log}
    TRY
        Append To List    ${log}    open
        IF    ${shouldFail}
            Fail    Simulated error
        END
    EXCEPT
        No Operation
    FINALLY
        Append To List    ${log}    closed
    END

*** Test Cases ***
Cleanup Runs On Error And Success
    @{log}=    Create List
    Run With Cleanup    ${True}    ${log}
    Lists Should Be Equal    ${log}    ${{['open', 'closed']}}
