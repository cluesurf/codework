REBOL [Title: "Boolean Values"]

is-ready: true
has-error: false
print reduce [is-ready and not has-error (not is-ready) or has-error]
print logic? 1
