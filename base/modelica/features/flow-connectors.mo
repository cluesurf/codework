connector ElectricalPin
  Real voltage;
  flow Real current;
end ElectricalPin;

model Junction
  ElectricalPin pinA;
  ElectricalPin pinB;
  ElectricalPin pinC;
equation
  connect(pinA, pinB);
  connect(pinB, pinC);
  pinA.voltage = 5.0;
  pinA.current = 3.0;
  pinB.current = -1.0;
  // Conservation sum pinA.current + pinB.current + pinC.current = 0 -> pinC.current = -2.0
end Junction;
