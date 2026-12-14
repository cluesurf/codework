NB. Array assignment shares backing storage via reference counts until amended.
original =: 10 20 30
copy =: original

NB. Amending copy clones storage lazily because refcount > 1, preserving original.
copy =: 99 (0)} copy

ok =: (original -: 10 20 30) *. (copy -: 99 20 30)
