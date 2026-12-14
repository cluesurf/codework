*** Test Cases ***
Case Insensitive Variables
    ${TotalCount}=    Set Variable    ${0}
    ${totalcount}=    Evaluate    ${totalcount} + 1
    ${TOTALCOUNT}=    Evaluate    ${TOTALCOUNT} + 1
    Should Be Equal As Integers    ${TOTALCOUNT}    2
