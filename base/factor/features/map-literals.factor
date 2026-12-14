USING: assocs prettyprint ;
IN: map-literals

CONSTANT: ports H{
    { "http" 80 }
    { "https" 443 }
    { "ssh" 22 }
}

: lookup-port ( service -- port )
    ports at ;

"https" lookup-port .  ! 443
"ssh" lookup-port .    ! 22
