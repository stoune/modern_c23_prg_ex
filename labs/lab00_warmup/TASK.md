# Лабораторна робота № 0. Перший запуск без магії (`lab00_warmup`)

## 0. Перед початком: розпакуйте архів і перевірте структуру

1. Завантажте архів `lab00_warmup.zip` з розділу 1. Якщо ви завантажили його у Windows, скопіюйте його в Ubuntu за [Додатком А](https://dev.sasnyk.name/modern-c23/uk/latest/appendix/a-environment-setup#sec-app-a-wsl-files).
2. Розпакуйте його у домашню папку. У WSL2 це `~`, а не `C:`, бо шлях з кирилицею чи пробілами ламає інструменти збірки ([Додаток Б](https://dev.sasnyk.name/modern-c23/uk/latest/appendix/b-terminal-git#sec-appb-paths)).

   ```bash
   cd ~
   unzip lab00_warmup.zip        # якщо команди немає: sudo apt install -y unzip
   ```

   Архів містить папку `lab00_warmup/`, тож результат — `~/lab00_warmup`. Не створюйте вкладену папку `lab00_warmup/lab00_warmup/`.
3. Перевірте, що структура збігається з такою:

   ```text
   lab00_warmup/
   ├── CMakeLists.txt
   ├── TASK.md
   ├── src/
   │   ├── main.c
   │   ├── warmup.c      ← тут ви пишете код
   │   └── warmup.h
   └── tests/
       ├── test_lab00.c
       └── check_run.cmake
   ```

   Командою `cd ~/lab00_warmup && ls` мають з'явитися `CMakeLists.txt`, `src` і `tests`. Якщо їх немає, розпаковано не туди.
4. Усі команди з розділу 3 виконуйте з папки `~/lab00_warmup` (`pwd` має показувати її шлях). Не запускайте збірку з `src/`.
5. Перед першим комітом створіть репозиторій Git у цій папці (`git init`), як описано в [Додатку Б](https://dev.sasnyk.name/modern-c23/uk/latest/appendix/b-terminal-git#sec-appb-git). Коміт робіть після того, як тести проходять.
6. Якщо Clang або CMake не знайдено, перевірте встановлення за [Додатком А](https://dev.sasnyk.name/modern-c23/uk/latest/appendix/a-environment-setup#sec-app-a-verify), а основні команди терміналу дивіться в [Додатку Б](https://dev.sasnyk.name/modern-c23/uk/latest/appendix/b-terminal-git#sec-appb-commands).

## 1. Мета

Закріпити базовий 4-кроковий конвеєр компіляції `Clang` та автоматизацію збірки через `CMake + Ninja`. Навчитися використовувати константу `constexpr`, атрибут `[[nodiscard]]` та перевіряти відповідність стандарту C23 через `__STDC_VERSION__`.

## 2. Що потрібно встановити

- Компілятор **Clang 21+** (підтримка `-std=c23`, `constexpr`, `[[nodiscard]]`).
- **CMake 3.25+** та генератор збірки **Ninja** (у комплекті з **CTest**).
- Мережеве з'єднання, графічні бібліотеки або апаратні плати не потрібні.

## 3. Кроки виконання

1. Відкрийте `src/warmup.h` та `src/warmup.c`, ознайомтеся з контрактом функцій `warmup_is_c23_or_newer()` і `warmup_format_status()`.
2. Реалізуйте у `src/warmup.c`:
   - `warmup_is_c23_or_newer(long stdc_version)` має повертати `true`, якщо `stdc_version >= C23_MIN_VERSION`, і `false` інакше.
   - `warmup_format_status(long stdc_version, char *buf, size_t buf_size)` має перевіряти `buf == nullptr || buf_size == 0U`, форматувати рядок статусу через `snprintf()` і повертати `0` лише при успішному форматуванні для стандарту C23 (інакше `-1`).
3. Перевірте у `src/main.c`, що результат функцій із `[[nodiscard]]` не ігнорується, а програма повертає `EXIT_SUCCESS` або `EXIT_FAILURE`.
4. Виконайте збірку та тестування командами:

```bash
cmake -S . -B build -G Ninja -DCMAKE_C_COMPILER=clang
cmake --build build
ctest --test-dir build --output-on-failure
```

## 4. Критерії самоперевірки

- Проєкт компілюється без жодного попередження з прапорцями `-std=c23 -Wall -Wextra -Wpedantic -Werror`.
- `Lab00UnitTest` (`test_lab00`) перевіряє `warmup_is_c23_or_newer()` на значенні стандарту C23 (`202311L`), умовному тестовому значенні, більшому за поріг (`202400L`), а також на C17 (`201710L`) і `0L`, плюс обробку `nullptr` та нульового розміру буфера в `warmup_format_status()`.
- `Lab00CliTest` запускає реальний виконуваний файл `lab00_app`, перевіряє код завершення `0` та наявність рядка `"C23 environment ready"` у виведенні.

## 5. Типові помилки й підказки

- **Попередження `ignoring return value of function declared with 'nodiscard' attribute`:** збережіть результат виклику у змінну та перевірте його в умові `if`.
- **Попередження `unused parameter`:** доки параметр не використовується, або реалізуйте логіку, або тимчасово пригнічуйте через `(void)param;`.
- **Урізаний рядок у `snprintf()`:** функція `snprintf` повертає кількість символів, яка *була б* записана без урахування обмеження. Перевіряйте `written >= 0 && (size_t)written < buf_size`.

## 6. Додаткове завдання (необов'язкове)

Додайте до `src/main.c` виведення значень `CHAR_BIT` та `sizeof(void *)` і перегляньте проміжний асемблерний код файлу `src/warmup.c` командою `clang -std=c23 -O2 -S src/warmup.c -o warmup.s`.
