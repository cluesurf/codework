*** Keywords ***
Greet
    [Arguments]    ${name}    ${punctuation}=!
    RETURN    Hello, ${name}${punctuation}

*** Test Cases ***
Default And Overridden Arguments
    ${default}=    Greet    Ada
    ${custom}=    Greet    Ada    ?
    Should Be Equal    ${default}    Hello, Ada!
    Should Be Equal    ${custom}    Hello, Ada?
