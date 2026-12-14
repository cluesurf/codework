LOCAL player, observer
player = CREATEOBJECT("Player")
observer = CREATEOBJECT("HealthObserver")
BINDEVENT(player, "healthChanged", observer, "onHealthChanged")
RAISEEVENT(player, "healthChanged", 80)
? observer.lastHealth  && 80

DEFINE CLASS Player AS Custom
  PROCEDURE healthChanged(newHealth)
  ENDPROC
ENDDEFINE

DEFINE CLASS HealthObserver AS Custom
  lastHealth = 0
  PROCEDURE onHealthChanged(h)
    THIS.lastHealth = h
  ENDPROC
ENDDEFINE
