import QtQuick

// Stands in for Quickshell's Singleton: the kit's Time and Keypad are made with it (Time holds two clocks in it), and
// qmltestrunner has no Quickshell.
QtObject {
    default property list<QtObject> data
}
