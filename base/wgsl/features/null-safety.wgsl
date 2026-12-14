struct OptionalCity {
    hasValue: bool,
    cityCode: u32,
}

const CITY_BERKELEY: u32 = 0x424B59u;
const CITY_UNKNOWN: u32 = 0x554E4Bu;

fn findCity(code: u32) -> OptionalCity {
    if (code == CITY_BERKELEY) {
        return OptionalCity(true, CITY_BERKELEY);
    }
    return OptionalCity(false, 0u);
}

fn resolveCity(code: u32) -> u32 {
    let found = findCity(code);
    return select(CITY_UNKNOWN, found.cityCode, found.hasValue);
}
