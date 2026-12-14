---- MODULE RecordUpdate ----

Profile == [name |-> "Ada", role |-> "member", active |-> TRUE]

Promoted == [Profile EXCEPT !.role = "admin"]

UnchangedOriginal == Profile.role = "member" /\ Promoted.role = "admin"
====
