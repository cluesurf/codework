*** Keywords ***
Format Status
    [Arguments]    ${name}    ${unreadCount}
    RETURN    Hello, ${name} (${unreadCount} unread)

*** Test Cases ***
Interpolated Status Message
    ${msg}=    Format Status    Ada    ${3}
    Should Be Equal    ${msg}    Hello, Ada (3 unread)
