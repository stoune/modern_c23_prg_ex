#include "warmup.h"

#include <assert.h>
#include <stdio.h>
#include <string.h>

int main(void) {
    assert(warmup_is_c23_or_newer(202311L) == true);
    assert(warmup_is_c23_or_newer(202400L) == true);
    assert(warmup_is_c23_or_newer(201710L) == false);
    assert(warmup_is_c23_or_newer(0L) == false);

    char buf[128] = {0};
    assert(warmup_format_status(202311L, buf, sizeof(buf)) == 0);
    assert(strstr(buf, "C23 environment ready") != nullptr);

    assert(warmup_format_status(201710L, buf, sizeof(buf)) == -1);
    assert(warmup_format_status(202311L, nullptr, sizeof(buf)) == -1);
    assert(warmup_format_status(202311L, buf, 0U) == -1);

    char tiny[8] = {0};
    assert(warmup_format_status(202311L, tiny, sizeof(tiny)) == -1);

    printf("test_lab00: ALL PASSED\n");
    return 0;
}
