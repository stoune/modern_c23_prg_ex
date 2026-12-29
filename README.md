# Сучасне програмування мовою C (стандарт C23): код підручника

<p align="center">
  <a href="https://dev.sasnyk.name/modern-c23/uk/latest/">
    <img src="assets/book-cover.svg" alt="Обкладинка підручника «Сучасне програмування мовою C (стандарт C23)»" width="220">
  </a>
</p>

Приклади коду й лабораторні роботи до україномовного підручника Петра Сасника [«Сучасне програмування мовою C (стандарт C23)»](https://dev.sasnyk.name/modern-c23/uk/latest/). Читати книжку онлайн: [dev.sasnyk.name/modern-c23/uk/latest](https://dev.sasnyk.name/modern-c23/uk/latest/).

## Що потрібно

- **Clang 21** або новіший; приклади перевірено на Clang 21.1.8 (Ubuntu 26.04)
- **CMake 3.25+** і **Ninja**

Перевірте інструменти:

```bash
clang --version
cmake --version
ninja --version
```

Якщо команда компілятора у вашій системі має номер версії, пишіть `clang-21` замість `clang`.

## Як отримати код

```bash
git clone https://github.com/stoune/modern_c23_prg_ex.git
cd modern_c23_prg_ex
```

## Перевірка робочого місця

Скрипт `scripts/check_env.sh` перевіряє Clang, CMake, Ninja, Git, pkg-config, налагоджувач і необов’язкові пакети. Скрипт можна стягнути без клонування репозиторію:

```bash
curl -fsSL -o check_env.sh https://raw.githubusercontent.com/stoune/modern_c23_prg_ex/main/scripts/check_env.sh
bash check_env.sh
```

Прапорці `curl`: `-f` — помилка за HTTP-кодом 404 чи 500 замість збереження сторінки з помилкою, `-s` — без індикатора, `-S` — показувати помилку, `-L` — іти за перенаправленнями, `-o check_env.sh` — зберегти файл під цим іменем.

Якщо репозиторій уже клоновано, запускайте скрипт звідти: `bash scripts/check_env.sh`. Код виходу `0` означає, що базові інструменти знайдено, `1` — що бракує принаймні одного з них.

## Розділ 1. Архітектура, перша програма та абстрактна машина

Код до [розділу 1](https://dev.sasnyk.name/modern-c23/uk/latest/chapters/01-intro-architecture) лежить у каталозі [`examples/ch01_intro_architecture/`](examples/ch01_intro_architecture/).

| Файл | Що показує |
|---|---|
| [`hello.c`](examples/ch01_intro_architecture/hello.c) | Мінімальна програма: `main`, `printf`, код завершення |
| [`sum.c`](examples/ch01_intro_architecture/sum.c) | Змінні `int`, присвоєння та друк чисел через `%d` |
| [`bytes.c`](examples/ch01_intro_architecture/bytes.c) | Порядок байтів числа `0x12345678` у пам’яті |
| [`sizes.c`](examples/ch01_intro_architecture/sizes.c) | Розміри байта й покажчика |
| [`main.c`](examples/ch01_intro_architecture/main.c) | Аудит середовища: стандарт C, компілятор, розміри типів |
| [`build-stages.sh`](examples/ch01_intro_architecture/build-stages.sh) | Чотири окремі етапи трансляції `main.c` |
| [`CMakeLists.txt`](examples/ch01_intro_architecture/CMakeLists.txt) | Збірка `main.c` через CMake і Ninja |

Скомпілюйте й запустіть одну програму:

```bash
cd examples/ch01_intro_architecture
clang -std=c23 -Wall -Wextra -Wpedantic -Werror hello.c -o hello
./hello
```

У тому самому каталозі пройдіть чотири етапи трансляції. Проміжні файли з’являться в `build/audit-stages/`:

```bash
bash build-stages.sh
```

Зберіть аудит середовища через CMake:

```bash
cmake -S . -B build -G Ninja -DCMAKE_C_COMPILER=clang
cmake --build build
./build/audit_env
```

## Лабораторна робота № 0. Перший запуск без магії

Каталог [`labs/lab00_warmup/`](labs/lab00_warmup/), умова — у файлі [`TASK.md`](labs/lab00_warmup/TASK.md). Ви реалізуєте дві функції у `src/warmup.c`. З кореня репозиторію виконайте:

```bash
cd labs/lab00_warmup
cmake -S . -B build -G Ninja -DCMAKE_C_COMPILER=clang
cmake --build build
```

Перевірте розв’язок:

```bash
ctest --test-dir build --output-on-failure
```

До виконання завдання обидва тести падають, і це очікувано. Після правильної реалізації вони проходять.

Якщо ви клонували репозиторій, пропустіть в умові завантаження архіву та `git init`: файли вже на місці, а Git уже працює.

Еталонного розв’язку тут немає, тому не вмикайте параметр CMake `USE_SOLUTION`: він призначений для викладача.

## Ліцензії

Код поширюється за [ліцензією MIT](LICENSE), умови лабораторних робіт — за [CC BY-NC-ND 4.0](LICENSE-docs.md).
