NB. Runtime values carry their own type tags so one name can hold int then text.
dynamic_sequence =: 3 : 0
  slot =. 10
  first =. slot + 5
  slot =. 'ten'
  second =. # slot
  first , second
)

result =: dynamic_sequence ''   NB. 15 3
ok =: result -: 15 3
