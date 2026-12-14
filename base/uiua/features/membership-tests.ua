# Memberof (∊) checks whether a boxed role belongs to the allowed roles array.
AllowedRoles ← {"admin" "editor" "viewer"}
IsAllowedRole ← |1.1 ∊ ∶ AllowedRoles □

EditorOk ← IsAllowedRole "editor"
GuestOk ← IsAllowedRole "guest"

⍤ "editor should be allowed" =1 EditorOk
⍤ "guest should be denied" =0 GuestOk
&p [EditorOk GuestOk]
