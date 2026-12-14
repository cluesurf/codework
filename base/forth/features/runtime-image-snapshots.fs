variable session-counter
42 session-counter !

: show-session ( -- )
  session-counter @ . cr ;

\ Gforth savesystem dumps the live dictionary and variables to snap.fi
: save-snapshot ( -- )
  s" savesystem snap.fi" evaluate ;

\ Relaunch from snapshot: gforth -i snap.fi -e "show-session bye"
show-session \ 42
