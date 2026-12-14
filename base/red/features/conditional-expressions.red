Red []

temp: 22
tier: case [
    temp >= 30 ["hot"]
    temp >= 15 ["mild"]
    true ["cold"]
]

print tier  ; mild
