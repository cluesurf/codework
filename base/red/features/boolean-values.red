Red []

is-ready: true
has-error: false

print is-ready and not has-error     ; true
print (not is-ready) or has-error    ; false
print [logic? is-ready logic? 1]     ; true false
