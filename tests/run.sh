#!/bin/sh
# The kit's tests: every part made at scale 1 and 2, and the rules between the kit and its apps.
#   tests/run.sh          (needs qmltestrunner, from Qt's declarative tools)
cd "$(dirname "$0")/.." || exit 1
runner=$(command -v qmltestrunner || command -v qmltestrunner6 || echo /usr/lib/qt6/bin/qmltestrunner)
# the kit under test first, the stub Quickshell (the real one is part of the quickshell program, not a QML module)
QT_QPA_PLATFORM=offscreen QML_XHR_ALLOW_FILE_READ=1 exec "$runner" -input tests/tst_kit.qml -import . -import tests/stubs "$@"
