*** Variables ***
${count}      ${2}
@{scores}     ${10}    ${20}
&{meta}       active=${1}

*** Test Cases ***
Category Sigils Total
    ${len}=    Get Length    ${scores}
    ${total}=    Evaluate    ${count} + ${len}
    Should Be Equal As Integers    ${total}    4
    Should Be Equal As Integers    ${meta}[active]    1
