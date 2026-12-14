/ Backtick-prefixed symbols are interned for constant-time equality checks.
left:`ready
right:`ready
paused:`paused

sameReady:left=right     / 1
samePaused:left=paused   / 0
(sameReady;samePaused)
