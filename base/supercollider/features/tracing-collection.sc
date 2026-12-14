(
var head = (label: "head", next: (label: "middle", next: (label: "tail")));
{
    var orphanA = IdentityDictionary.new;
    var orphanB = IdentityDictionary.new;
    orphanA[\peer] = orphanB;
    orphanB[\peer] = orphanA;
}.value;
// Incremental tracing GC keeps head's chain live and reclaims the orphan cycle.
[head[\label], head[\next][\next][\label]].postln;
)
