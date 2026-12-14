# jq manages jv values with automatic reference counting and copy-on-write.
def trackedBuffer($label):
  { label: $label, bytes: [1, 2, 3] };

trackedBuffer("alpha") as $first
| $first as $second
| null as $first
| { active: $second.label, remainingRefs: 1 }
