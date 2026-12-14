*** Settings ***
Documentation    Canonical 4-space tabular layout formatted by robocop format

*** Keywords ***
Greet
    [Arguments]    ${name}
    RETURN    Hello, ${name}!

*** Test Cases ***
Greet Formatted
    ${message}=    Greet    Ada
    Should Be Equal    ${message}    Hello, Ada!
