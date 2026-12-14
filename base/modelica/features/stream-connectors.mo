connector FluidPort
  Real pressure;
  flow Real massFlow;
  stream Real specificEnthalpy;
end FluidPort;

model MixingJunction
  FluidPort supplyA;
  FluidPort supplyB;
  FluidPort outlet;
  Real mixedTemp;
equation
  connect(supplyA, outlet);
  connect(supplyB, outlet);
  supplyA.massFlow = 1.0;
  supplyA.specificEnthalpy = 300.0;
  supplyB.massFlow = 1.0;
  supplyB.specificEnthalpy = 400.0;
  // Flow-direction-aware enthalpy mixing at the outlet -> 350.0 K
  mixedTemp = inStream(outlet.specificEnthalpy);
end MixingJunction;
