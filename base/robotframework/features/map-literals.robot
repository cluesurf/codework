*** Variables ***
&{ports}    http=${80}    https=${443}    ssh=${22}

*** Test Cases ***
Dictionary Literal Lookup
    ${httpsPort}=    Set Variable    ${ports}[https]
    Should Be Equal As Integers    ${httpsPort}    443
