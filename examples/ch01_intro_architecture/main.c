#include <limits.h>
#include <stdio.h>
#include <stdlib.h>

int main(void) {
    puts("=== Аудит системного середовища C23 ===");

    /* Перевірка версії стандарту C, активованої компілятором */
#ifdef __STDC_VERSION__
    printf("Стандарт C (__STDC_VERSION__) : %ldL\n", __STDC_VERSION__);
#else
    puts("Увага: нестандартний режим компіляції.");
#endif

    /* Ідентифікація компілятора Clang */
#ifdef __clang__
    printf("Компілятор                    : Clang %d.%d.%d\n",
           __clang_major__, __clang_minor__, __clang_patchlevel__);
#endif

    /* Апаратні характеристики пам'яті та подання покажчика */
    printf("Розмір байта (CHAR_BIT)       : %d біт\n", CHAR_BIT);
    printf("Розмір покажчика (void*)      : %zu байт (%zu бітів подання)\n",
           sizeof(void *), sizeof(void *) * CHAR_BIT);
    printf("Розмір базового типу int      : %zu байт\n", sizeof(int));

    return EXIT_SUCCESS;
}
