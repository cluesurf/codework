Red []

nickname: none

display-name: func [name] [
    either none? name ["guest"] [name]
]

print display-name nickname  ; guest
print display-name ""        ; empty string is distinct from none
