\ Forth-2012 character literals evaluate directly to numeric code points
'A' constant letter
s" Ω" drop xc@ constant omega

: code-point ( ch -- u )
  ;

letter code-point . cr \ 65
omega code-point . cr  \ 937
