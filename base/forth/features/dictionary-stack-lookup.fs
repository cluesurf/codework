\ Base dictionary defines rate = 2
2 constant rate

\ Create an overlay wordlist defining rate = 5
wordlist constant overlay-wl
get-current
overlay-wl set-current
5 constant rate
set-current

\ Push overlay wordlist onto the search-order stack
get-order overlay-wl swap 1+ set-order
rate . cr \ 5

\ Pop overlay wordlist to revert to the base dictionary binding
previous
rate . cr \ 2
