import QtQuick

// Stands in for Quickshell's SystemClock (Time uses two of them).
QtObject {
    enum Precision { Hours, Minutes, Seconds }

    property int precision: SystemClock.Seconds
    property bool enabled: true
    property date date: new Date()
}
