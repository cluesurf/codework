Function AddTenLocally%(amount%)
    amount% = amount% + 10
    Return amount%
End Function

Local price% = 50
Local result% = AddTenLocally%(price%)
Print result% ; 60
Print price%  ; 50 (unchanged)
