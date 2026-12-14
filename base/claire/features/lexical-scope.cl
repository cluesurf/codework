base:integer := 10

[addBase(x:integer) : integer -> x + base]

[caller() : integer ->
  let base := 100 in
    addBase(5)] // uses outer base = 10, returns 15
