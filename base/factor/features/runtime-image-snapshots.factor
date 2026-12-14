USING: memory namespaces prettyprint ;
IN: runtime-image-snapshots

SYMBOL: session-counter

: snapshot-session ( path -- )
    42 session-counter set-global
    save-image ;

: read-session ( -- n )
    session-counter get-global ;

! Save the live heap to disk, then launch `factor -i=snap.image`
! and run `read-session .` to read 42 immediately without re-init.
"snap.image" snapshot-session
read-session .  ! 42
