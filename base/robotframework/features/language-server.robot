*** Settings ***
Documentation    RobotCode / robotframework-lsp resolves hover docs and go-to-definition

*** Keywords ***
Greet
    [Documentation]    Format a greeting for the supplied name.
    [Arguments]    ${name}
    RETURN    Hello, ${name}!

*** Test Cases ***
Hover And Jump To Greet
    ${msg}=    Greet    Ada
    Should Be Equal    ${msg}    Hello, Ada!
