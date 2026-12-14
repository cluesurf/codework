global type n_player from nonvisualobject
event ue_health_changed ( long al_new_health )
end type

type variables
long il_last_observed = 0
end variables

event ue_health_changed;
il_last_observed = al_new_health
end event

n_player lnv_player
lnv_player = CREATE n_player
lnv_player.EVENT ue_health_changed(80)
