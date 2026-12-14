package UnitsDemo
  type Meter = Real(quantity = "Length", unit = "m");
  type Second = Real(quantity = "Time", unit = "s");
  type MeterPerSecond = Real(quantity = "Velocity", unit = "m/s");

  model Kinematics
    parameter Meter distance = 100.0;
    parameter Second duration = 10.0;
    MeterPerSecond speed;
  equation
    // Derives 10.0 m/s; adding Meter + Second fails dimensional checking
    speed = distance / duration;
  end Kinematics;
end UnitsDemo;
