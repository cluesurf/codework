var is-ready = $true
var has-error = $false

var ok = (and $is-ready (not $has-error))
var bad = (or (not $is-ready) $has-error)
put $ok $bad (kind-of $is-ready) (kind-of (num 1))
