global type n_scope_guard from nonvisualobject
end type

type variables
string is_name
n_log inv_log
end variables

on n_scope_guard.destroy
inv_log.of_append("drop:" + is_name)
call super::destroy
end on

// Reverse-order DESTROY triggers inner then outer immediately
n_scope_guard lnv_outer, lnv_inner
lnv_outer = CREATE n_scope_guard
lnv_inner = CREATE n_scope_guard
DESTROY lnv_inner
DESTROY lnv_outer
