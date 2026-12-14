is-ready = true
has-error = false

check:
  (is-ready and not(has-error)) is true
  (not(is-ready) or has-error) is false
  (1 and true) raises "Boolean"
end
