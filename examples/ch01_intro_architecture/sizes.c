#include <limits.h>
#include <stdio.h>
#include <stdlib.h>

int main(void) {
    printf("CHAR_BIT = %d, sizeof(void*) = %zu байт\n", CHAR_BIT, sizeof(void *));
    return EXIT_SUCCESS;
}
