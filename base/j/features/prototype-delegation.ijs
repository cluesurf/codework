NB. coinsert links locale bike to prototype vehicle while binding wheels dynamically.
cocurrent 'vehicle'
wheels =: 4
describe =: 3 : '(": wheels) , '' wheels'''

cocurrent 'bike'
coinsert 'vehicle'
wheels =: 2

cocurrent 'base'
vehicle_desc =: describe_vehicle_ ''   NB. '4 wheels'
bike_desc =: describe_bike_ ''         NB. '2 wheels'
ok =: (vehicle_desc -: '4 wheels') *. (bike_desc -: '2 wheels')
