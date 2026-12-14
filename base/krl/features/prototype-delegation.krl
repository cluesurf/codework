[Vehicle UNIT Prototype
  <wheels 4>
  <describe (LAMBDA (self)
    (CONCAT (GETVALUE self 'wheels) " wheels"))>]

[Bike UNIT Individual
  <SELF (a Vehicle with wheels = 2)>]

(LIST (SEND 'Vehicle 'describe)
      (SEND 'Bike 'describe)) ; => ("4 wheels" "2 wheels")
