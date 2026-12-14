"Any object responding to speak works without a shared inheritance hierarchy"
(| parent* = traits oddball.
   dog = (| speak = ( 'woof' ) |).
   robot = (| speak = ( 'beep' ) |).
   announce: speaker = ( speaker speak ).
   demo = ( (announce: dog), ' / ', (announce: robot) ).
|)
