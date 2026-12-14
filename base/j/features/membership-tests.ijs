NB. Dyadic e. tests membership against an array or boxed collection directly.
allowed_roles =: 'admin' ; 'editor' ; 'viewer'

is_allowed_role =: 3 : '(< y) e. allowed_roles'

r1 =: is_allowed_role 'editor'   NB. 1
r2 =: is_allowed_role 'guest'    NB. 0
ok =: (r1 = 1) *. (r2 = 0)
