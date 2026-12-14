local vehicle = {
    wheels = 4,
    function describe() {
        return wheels + " wheels";
    }
};

local bike = { wheels = 2 };
bike.setdelegate(vehicle);
print(vehicle.describe() + " / " + bike.describe() + "\n");
