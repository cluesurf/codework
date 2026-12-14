// Model multi-quantity fluid ports as structured connector environments.
fluidPort(p, m, h) = environment {
    pressure = p;
    massFlow = m;
    specificEnthalpy = h;
};

// Mixing junction computes flow-weighted enthalpy without zero-flow singularities.
mixJunction(portA, portB) = fluidPort(outPressure, totalFlow, mixedEnthalpy)
with {
    m1 = max(portA.massFlow, 0.0);
    m2 = max(portB.massFlow, 0.0);
    totalFlow = m1 + m2;
    outPressure = min(portA.pressure, portB.pressure);
    mixedEnthalpy = select2(
        totalFlow > 1e-9,
        0.5 * (portA.specificEnthalpy + portB.specificEnthalpy),
        (m1 * portA.specificEnthalpy + m2 * portB.specificEnthalpy) / max(totalFlow, 1e-9)
    );
};

pipeA = fluidPort(101325.0, 1.0, 300.0);
pipeB = fluidPort(101325.0, 1.0, 400.0);
outlet = mixJunction(pipeA, pipeB);

// Outlet connector yields (101325.0 Pa, 2.0 kg/s, 350.0 K)
process = outlet.pressure, outlet.massFlow, outlet.specificEnthalpy;
