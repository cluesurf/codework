is-ready = true
has-error = false

can-proceed = is-ready and not has-error
blocked = not is-ready or has-error
strict-bool = typeof is-ready == "boolean" and (1 === true)
console.log can-proceed, blocked, strict-bool
