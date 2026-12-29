#ifndef LAB00_WARMUP_H
#define LAB00_WARMUP_H

#include <stddef.h>

constexpr long C23_MIN_VERSION = 202311L;

[[nodiscard]] bool warmup_is_c23_or_newer(long stdc_version);
[[nodiscard]] int warmup_format_status(long stdc_version, char *buf, size_t buf_size);

#endif /* LAB00_WARMUP_H */
