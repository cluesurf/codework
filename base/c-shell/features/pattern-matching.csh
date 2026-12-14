#!/bin/csh -f
foreach score ( 100 88 65 42 )
    switch ( "$score" )
        case 100:
            set grade = "perfect"
            breaksw
        case [89][0-9]:
            set grade = "strong"
            breaksw
        case [67][0-9]:
            set grade = "passing"
            breaksw
        default:
            set grade = "retry"
            breaksw
    endsw
    echo "$score -> $grade"
end
