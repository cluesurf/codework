USING: kernel math prettyprint ;
IN: boolean-values

CONSTANT: is-ready t
CONSTANT: has-error f

is-ready has-error not and .  ! t
is-ready not has-error or .   ! f
f 3 5 > or .                  ! f
t boolean? .                  ! t
1 boolean? .                  ! f (integers are truthy in `if`, not booleans)
