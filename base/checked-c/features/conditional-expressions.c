#include <stdchecked.h>
#include <stdio.h>

nt_array_ptr<const char> weather_tier(int temp) _Checked {
    nt_array_ptr<const char> const tier = (temp >= 30) ? "hot" : (temp >= 15) ? "mild" : "cold";
    return tier;
}

int main(void) {
    printf("%s %s %s\n", weather_tier(33), weather_tier(20), weather_tier(5));
    return 0;
}
