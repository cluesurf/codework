Set person / Ada /, birthYear / 1843 /;
Set pair(person, birthYear) / Ada.1843 /;
File stdout / '' /;
loop(pair(person, birthYear),
   put stdout person.tl:0 ' ' birthYear.tl:0 /;
);
