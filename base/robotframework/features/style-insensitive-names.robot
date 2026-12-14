*** Variables ***
${user_id}    ${7}

*** Keywords ***
Get User Id
    RETURN    ${userId}

*** Test Cases ***
Style Insensitive Lookup
    ${result}=    get_user_id
    Should Be Equal As Integers    ${result}    7
