#Requires AutoHotkey v2.0

vehicle := Object()
vehicle.wheels := 4
vehicle.DefineProp("Describe", { Call: (this) => this.wheels " wheels" })

bike := Object()
bike.Base := vehicle
bike.wheels := 2

vehicleDesc := vehicle.Describe() ; "4 wheels"
bikeDesc := bike.Describe()       ; "2 wheels"
