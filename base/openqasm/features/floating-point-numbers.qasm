OPENQASM 3.0;

def circleArea(float[64] radius) -> float[64] {
  return 3.141592653589793 * radius * radius;
}

float[64] area = circleArea(2.5);
float[64] posInf = 1.0 / 0.0;
float[64] notANumber = 0.0 / 0.0;
bool nanSelfUnequal = (notANumber != notANumber);
