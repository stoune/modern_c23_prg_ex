#include <stdint.h>
#include <stdio.h>

int main(void)
{
    uint32_t x = 0x12345678u;
    const unsigned char *p = (const unsigned char *)&x;

    for (size_t i = 0; i < sizeof x; ++i) {
        printf("адреса %p: 0x%02x\n", (const void *)(p + i), p[i]);
    }
    return 0;
}
