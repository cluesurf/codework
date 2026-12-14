*** Keywords ***
# Double an integer value and return the product
Double Value
    [Arguments]    ${n}
    ${result}=    Evaluate    2 * ${n}
    RETURN    ${result}    # multiplies n by 2

*** Test Cases ***
Verify Double Value
    ${out}=    Double Value    ${7}
    Should Be Equal As Integers    ${out}    14
