#include "warmup.h"

#include <stdio.h>

bool warmup_is_c23_or_newer(long stdc_version) {
    /* TODO: Поверніть true, якщо stdc_version >= C23_MIN_VERSION. */
    (void)stdc_version;
    return false;
}

int warmup_format_status(long stdc_version, char *buf, size_t buf_size) {
    /* TODO: Перевірте buf == nullptr || buf_size == 0U, викличте
       warmup_is_c23_or_newer(stdc_version) та сформуйте рядок через snprintf. */
    (void)stdc_version;
    if (buf == nullptr || buf_size == 0U) {
        return -1;
    }
    (void)snprintf(buf, buf_size, "TODO: implement warmup_format_status");
    return -1;
}
