#!/usr/bin/env bash
set -u

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

MISSING=0

ok()      { echo -e "${GREEN}[OK]${NC}      $1"; }
warn()    { echo -e "${YELLOW}[WARN]${NC}    $1"; }
missing() { echo -e "${RED}[MISSING]${NC} $1 — $2"; MISSING=$((MISSING + 1)); }

echo "=== Перевірка робочого середовища курсу C23 ==="

# 1. Перевірка Clang (>= 21)
if command -v clang >/dev/null 2>&1; then
    CLANG_VER=$(clang --version | head -n 1 | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -n 1)
    CLANG_MAJOR=${CLANG_VER%%.*}
    if [ -n "$CLANG_MAJOR" ] && [ "$CLANG_MAJOR" -ge 21 ]; then
        ok "clang ${CLANG_VER}"
    else
        missing "clang ${CLANG_VER:-невідома}" "потрібна версія >= 21 (див. Додаток А)"
    fi
else
    missing "clang" "встановіть згідно з Додатком А"
fi

# 2. CMake, Ninja, Git, pkg-config
for tool in cmake ninja git pkg-config; do
    if command -v "$tool" >/dev/null 2>&1; then
        ok "$tool ($(command -v "$tool"))"
    else
        missing "$tool" "встановіть пакет $tool / ninja-build (див. Додаток А)"
    fi
done

# 3. Налагоджувач (GDB або LLDB)
if command -v gdb >/dev/null 2>&1; then
    ok "gdb ($(gdb --version | head -n 1))"
elif command -v lldb >/dev/null 2>&1; then
    ok "lldb ($(lldb --version | head -n 1))"
else
    missing "gdb / lldb" "встановіть: sudo apt install gdb (або lldb)"
fi

# 4. Опційні заголовки Cairo та Raylib (для Розділів 2–12)
if pkg-config --exists cairo 2>/dev/null || [ -f /usr/include/cairo/cairo.h ] || [ -f /opt/homebrew/include/cairo/cairo.h ]; then
    ok "Cairo (cairo.h знайдено)"
else
    warn "Cairo системно не знайдено — знадобиться з Розділу 8 (встановіть libcairo2-dev або brew install cairo)"
fi

if pkg-config --exists raylib 2>/dev/null || [ -f /usr/include/raylib.h ] || [ -f /usr/local/include/raylib.h ] || [ -f /opt/homebrew/include/raylib.h ]; then
    ok "Raylib (raylib.h знайдено)"
else
    warn "Raylib системно не знайдено — проєкти підтягуватимуть його через CMake FetchContent/CPM"
fi

# 5. Мережеві утиліти для Розділів 11–13
if command -v ping >/dev/null 2>&1 && (command -v nc >/dev/null 2>&1 || command -v ncat >/dev/null 2>&1); then
    ok "Мережеві утиліти (ping, nc)"
else
    warn "ping / nc не знайдено — знадобляться з Розділу 11 (sudo apt install iputils-ping netcat-openbsd)"
fi

# 6. Опційно: Docker (для контейнерної пісочниці)
if command -v docker >/dev/null 2>&1 && docker compose version >/dev/null 2>&1; then
    ok "Docker + Compose ($(docker --version))"
else
    warn "Docker не знайдено (потрібен лише для опційної веб-пісочниці; див. Додаток А.3.5)"
fi

echo "==============================================="
if [ "$MISSING" -eq 0 ]; then
    echo -e "${GREEN}Базову готовність робочого місця підтверджено!${NC}"
    exit 0
else
    echo -e "${RED}Виявлено відсутні базові компоненти: ${MISSING}.${NC} Встановіть їх згідно з Додатком А."
    exit 1
fi
