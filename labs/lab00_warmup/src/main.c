#include "warmup.h"

#include <stdio.h>
#include <stdlib.h>

int main(void) {
#ifdef __STDC_VERSION__
    long stdc_ver = __STDC_VERSION__;
#else
    long stdc_ver = 0L;
#endif

    bool ok = warmup_is_c23_or_newer(stdc_ver);
    char message[128] = {0};
    int status = warmup_format_status(stdc_ver, message, sizeof(message));

    if (!ok || status != 0) {
        fprintf(stderr, "%s\n", message[0] != '\0' ? message : "C23 check failed");
        return EXIT_FAILURE;
    }

    printf("%s\n", message);
    return EXIT_SUCCESS;
}
