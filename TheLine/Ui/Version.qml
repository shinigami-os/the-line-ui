pragma Singleton

import QtQuick

// The API level of the kit: major.minor, the same as the version of the module in qmldir (`singleton Version 1.N`).
// Anything that adds to the kit, or that an app starts to depend on (a new type, a new property), raises the minor
// there and here; an app that needs it imports `TheLine.Ui 1.N`, so a kit that is too old fails at once, saying which
// version is missing, instead of a part of the app failing to load.
QtObject {
    readonly property int major: 1
    readonly property int minor: 1
    readonly property string text: major + "." + minor
}
