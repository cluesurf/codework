*** Keywords ***
Connect
    [Arguments]    ${host}    ${port}    ${tls}
    ${scheme}=    Set Variable If    ${tls}    https    http
    RETURN    ${scheme}://${host}:${port}

*** Test Cases ***
Reordered Named Arguments
    ${url}=    Connect    tls=${True}    port=${443}    host=example.com
    Should Be Equal    ${url}    https://example.com:443
