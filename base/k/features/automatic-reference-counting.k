/ K vectors and dictionaries use deterministic automatic reference counting.
/ Modelled handle tracker showing deterministic release on the final drop:
log:()
refCounts:()!()

alloc:{[label]
  refCounts::@[refCounts;label;:;1]
  label}

retain:{[label]
  refCounts::@[refCounts;label;+;1]
  label}

release:{[label]
  refCounts::@[refCounts;label;-;1]
  $[0=refCounts label; log::log,,"deinit:",$label; ]
  (::)}

first:alloc `alpha
second:retain first
first:release first     / log stays () while second holds a reference
second:release second   / log becomes ,"deinit:alpha"
log
