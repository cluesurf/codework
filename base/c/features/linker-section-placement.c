#include <stdint.h>
#include <stdio.h>

#if defined(__APPLE__)
#define BOOT_SECTION "__DATA,boot_header"
#else
#define BOOT_SECTION ".boot_header"
#endif

__attribute__((section(BOOT_SECTION), used))
static const uint32_t BOOT_MAGIC = 0xCAFEBABEU;

int main(void) {
    printf("0x%X\n", BOOT_MAGIC);
    return 0;
}
