$( Metamath statements use $ sigils and support sigil-prefixed symbols $)
$c scalar array map int |- = + len $count @scores %meta 2 4 [ 10 , 20 ] { active : 1 } $.

count-def $a |- $count = 2 $.
scores-def $a |- @scores = [ 10 , 20 ] $.
meta-def $a |- %meta = { active : 1 } $.
scores-len $a |- len @scores = 2 $.
total-eq $a |- ( $count + len @scores ) = 4 $.
