#!/bin/sh
# qmllint over the kit: no warning is left (the "not declared as singleton" ones are qmllint reading a file alone, without
# its module, and are not counted).   tests/lint.sh
cd "$(dirname "$0")/.." || exit 1
lint=$(command -v qmllint || command -v qmllint6 || echo /usr/lib/qt6/bin/qmllint)
out=$("$lint" -I tests/stubs -I . TheLine/Ui/*.qml 2>&1 | grep -E "^(Warning|Error)" | grep -v "not declared as singleton in qmldir")
if [ -n "$out" ]; then
    printf '%s\n' "$out"
    exit 1
fi
echo "qmllint: the kit is clean"
