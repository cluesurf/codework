*** Variables ***
${greeting}    Hello, "world"\n

*** Test Cases ***
Escaped String Literal
    Should Start With    ${greeting}    Hello, "world"
    Should End With    ${greeting}    ${\n}
