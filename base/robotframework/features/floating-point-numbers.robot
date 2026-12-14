*** Keywords ***
Circle Area
    [Arguments]    ${radius}
    ${area}=    Evaluate    3.141592653589793 * ${radius} * ${radius}
    RETURN    ${area}

*** Test Cases ***
IEEE 754 Arithmetic And Specials
    ${area}=    Circle Area    ${2.5}
    Should Be Equal As Numbers    ${area}    19.634954084936208
    ${inf}=    Evaluate    float('inf')
    ${nan}=    Evaluate    float('nan')
    Should Be True    math.isinf(${inf})    modules=math
    Should Be True    ${nan} != ${nan}
