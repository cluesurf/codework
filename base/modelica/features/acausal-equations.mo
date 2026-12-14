model Resistor
  parameter Real resistance = 10.0;
  Real voltage;
  Real current;
equation
  voltage = current * resistance;
end Resistor;

model AcausalResistorDemo
  // Solves for current = 0.5 given voltage = 5.0
  Resistor givenVoltage(voltage = 5.0);
  // Solves for voltage = 5.0 given current = 0.5
  Resistor givenCurrent(current = 0.5);
end AcausalResistorDemo;
