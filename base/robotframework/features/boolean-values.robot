*** Variables ***
${isReady}     ${True}
${hasError}    ${False}

*** Test Cases ***
Boolean Algebra And Strict Check
    ${ok}=    Evaluate    ${isReady} and not ${hasError}
    ${bad}=    Evaluate    not ${isReady} or ${hasError}
    ${isBool}=    Evaluate    isinstance(${1}, bool)
    Should Be True    ${ok}
    Should Not Be True    ${bad}
    Should Not Be True    ${isBool}
