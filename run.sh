#!/bin/sh

# run.sh

# Builds the app and starts it.
# If it is already running, the old one is closed first.
# App logs are saved in build/app.log
#
# Requirements:
#   - Linux (made on EndeavourOS / Arch)
#   - Qt 6.8 or newer
#   - CMake 3.21 or newer
#   - Ninja
#   - C++17 compiler (GCC or Clang)
#   - setsid (from util-linux)
#   - A desktop session (X11 or Wayland)
#
# Other systems are not tested.

cd "$(dirname "$0")" || exit 1

if [ -f build/app.pid ]; then
    kill "$(cat build/app.pid)" 2>/dev/null
    rm -f build/app.pid
fi

cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Debug \
    && cmake --build build \
    && ln -sf build/compile_commands.json . \
    || exit 1

setsid sh -c 'echo $$ > build/app.pid; exec ./build/app' >build/app.log 2>&1 </dev/null &

clear
