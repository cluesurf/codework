*** Keywords ***
Positive Ratio
    [Arguments]    ${numerator}    ${denominator}
    Should Be True    ${denominator} > 0    Denominator must be positive
    ${ratio}=    Evaluate    ${numerator} / ${denominator}
    RETURN    ${ratio}

*** Test Cases ***
Assert Positive Denominator
    ${q}=    Positive Ratio    ${15}    ${3}
    Should Be Equal As Numbers    ${q}    5.0
