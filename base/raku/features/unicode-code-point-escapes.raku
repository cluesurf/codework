my Str $badge = "\x[03BB] \x[1F680]";
my @scalars = $badge.ords;

say $badge;
say @scalars.map(*.fmt('0x%04X')).join(', ');
say @scalars.elems;
