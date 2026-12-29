#!/usr/bin/env bash
set -euo pipefail

source_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
build_dir="${1:-build/audit-stages}"
compiler="${CC:-clang}"
flags=(-std=c23 -Wall -Wextra -Wpedantic -Werror)

mkdir -p -- "$build_dir"
"$compiler" "${flags[@]}" -E "$source_dir/main.c" -o "$build_dir/main.i"
"$compiler" "${flags[@]}" -S "$build_dir/main.i" -o "$build_dir/main.s"
"$compiler" -c "$build_dir/main.s" -o "$build_dir/main.o"
"$compiler" "$build_dir/main.o" -o "$build_dir/audit_env"
"$build_dir/audit_env"
