local vehicle = {
  wheels: 4,
  describe():: std.toString(self.wheels) + ' wheels',
};

local bike = vehicle + {
  wheels: 2,
};

{
  bikeDescription: bike.describe(),         // "2 wheels"
  vehicleDescription: vehicle.describe(),   // "4 wheels"
}
