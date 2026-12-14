NB. Tail-position self-reference ($:) with an accumulator sums 1..100000 cleanly.
sum_to =: ]`((<:@:[) $: +) @. ([ > 0:)

total =: 100000 sum_to 0   NB. 5000050000
small =: 10 sum_to 0       NB. 55
ok =: (total = 5000050000) *. (small = 55)
