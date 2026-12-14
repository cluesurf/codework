*** Settings ***
Documentation    Checked with: robocop check official-static-linter.robot

*** Keywords ***
Check Flag
    [Arguments]    ${flag}
    ${temp}=    Set Variable    ${5}
    IF    ${flag} == ${True}
        RETURN    ${True}
    END
    RETURN    ${False}
