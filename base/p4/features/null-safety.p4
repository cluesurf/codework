#include <core.p4>

const bit<24> CODE_BKY      = 24w0x424B59; // "BKY"
const bit<16> CITY_BERKELEY = 16w1;
const bit<16> CITY_UNKNOWN  = 16w0;

header optional_city_h {
    bit<16> city_id;
}

void findCity(in bit<24> code, out optional_city_h result) {
    if (code == CODE_BKY) {
        result.setValid();
        result.city_id = CITY_BERKELEY;
    } else {
        result.setInvalid();
    }
}

bit<16> cityOrUnknown(in bit<24> code) {
    optional_city_h found;
    findCity(code, found);
    return found.isValid() ? found.city_id : CITY_UNKNOWN;
}
