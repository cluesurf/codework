NB. Indexing ({) checks bounds dynamically and signals an index error out of range.
read_at =: 4 : 'y { x'

safe_read =: 4 : 0
  try.
    x read_at y
  catch.
    'index error'
  end.
)

nums =: 10 20 30
r_valid =: nums read_at 2     NB. 30
r_oob =: nums safe_read 5     NB. 'index error'
ok =: (r_valid = 30) *. (r_oob -: 'index error')
