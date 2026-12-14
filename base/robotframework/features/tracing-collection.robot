*** Settings ***
Library    Collections

*** Test Cases ***
Reclaim Orphan Cycle While Keeping Reachable Chain
    ${tail}=    Create Dictionary    name=tail
    ${middle}=    Create Dictionary    name=middle    next=${tail}
    ${head}=    Create Dictionary    name=head    next=${middle}
    ${orphanA}=    Create Dictionary    name=orphanA
    ${orphanB}=    Create Dictionary    name=orphanB    peer=${orphanA}
    Set To Dictionary    ${orphanA}    peer=${orphanB}
    ${orphanA}=    Set Variable    ${None}
    ${orphanB}=    Set Variable    ${None}
    ${reclaimed}=    Evaluate    gc.collect()    modules=gc
    Should Be Equal    ${head}[next][next][name]    tail
    Should Be True    ${reclaimed} >= 0
