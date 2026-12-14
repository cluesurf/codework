OPENQASM 3.0;

const int[32] CODE_BKY = 1;
const int[32] CITY_BERKELEY = 101;
const int[32] CITY_UNKNOWN = 0;

def findCity(int[32] code, mutable array[int[32], 1] foundCity) -> bool {
  if (code == CODE_BKY) {
    foundCity[0] = CITY_BERKELEY;
    return true;
  }
  return false;
}

array[int[32], 1] slot = {0};
int[32] resolved = CITY_UNKNOWN;
if (findCity(CODE_BKY, slot)) {
  resolved = slot[0];
}
