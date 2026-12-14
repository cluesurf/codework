var vehicle = {
    wheels: 4,
    describe: function() {
        return string(wheels) + " wheels";
    }
};

var bike = { wheels: 2 };
static_set(bike, vehicle);

var vehicle_desc = vehicle.describe();
var bike_desc = bike.describe();
