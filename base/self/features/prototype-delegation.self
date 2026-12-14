"bike delegates describe to vehicle via parent* while binding self to bike"
(| parent* = traits oddball.
   vehicle = (|
       wheels = 4.
       describe = ( wheels printString, ' wheels' ).
   |).
   bike = (|
       parent* = vehicle.
       wheels = 2.
   |).
   demo = ( (vehicle describe), ' vs ', (bike describe) ).
|)
