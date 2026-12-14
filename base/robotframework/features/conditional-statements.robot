*** Settings ***
Library    Collections

*** Keywords ***
Record Sign
    [Arguments]    ${n}    ${log}
    IF    ${n} > 0
        Append To List    ${log}    pos
    ELSE IF    ${n} == 0
        Append To List    ${log}    zero
    ELSE
        Append To List    ${log}    neg
    END

*** Test Cases ***
Branch On Numeric Sign
    @{log}=    Create List
    Record Sign    ${5}    ${log}
    Record Sign    ${0}    ${log}
    Record Sign    ${-3}    ${log}
    Lists Should Be Equal    ${log}    ${{['pos', 'zero', 'neg']}}
