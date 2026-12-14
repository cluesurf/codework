# Copying a binding shares its refcounted buffer in O(1); updating clones lazily on write.
Original ← [10 20 30]
Shared ← Original

# Updating index 0 triggers copy-on-write separation without altering Original.
Updated ← ⍜(⊡0|◌99) Shared

⍤ "Original stays [10 20 30]" ≍ [10 20 30] Original
⍤ "Updated becomes [99 20 30]" ≍ [99 20 30] Updated
&p {Original Updated}
