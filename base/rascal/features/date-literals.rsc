module DateDemo

import DateTime;

tuple[int, int, int] landingParts() {
    datetime landing = $1969-07-20$;
    return <landing.year, landing.month, landing.day>;
}
