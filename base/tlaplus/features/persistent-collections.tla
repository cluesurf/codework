---- MODULE PersistentCollections ----
EXTENDS Sequences

Base == <<1, 2, 3>>
Next == Append(Base, 4)

Both == <<Base, Next>>
====
