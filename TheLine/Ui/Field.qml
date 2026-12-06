pragma ComponentBehavior: Bound

import QtQuick

// A field: 1 px border, a › prompt in accent. A secret is drawn as dots.
FocusScope {
    id: field

    property alias text: input.text
    property string placeholder
    property bool secret: false
    property bool invalid: false
    property string prompt: "›"
    property alias validator: input.validator
    signal accepted

    height: Theme.u(52)
    width: parent ? parent.width : 0

    Rectangle {
        anchors.fill: parent
        color: Theme.inset
        border.width: 1
        border.color: field.invalid ? Theme.error : (input.activeFocus ? Theme.accent : Theme.border)
        Behavior on border.color {
            ColorAnimation { duration: Anim.hover }
        }
    }

    Text {
        x: Theme.u(18)
        anchors.verticalCenter: parent.verticalCenter
        textFormat: Text.PlainText
        text: field.prompt
        color: Theme.accent
        font.family: Theme.fontMono
        font.pixelSize: Theme.u(17)
    }

    TextInput {
        id: input
        focus: true
        x: Theme.u(44)
        width: parent.width - Theme.u(62)
        height: parent.height
        verticalAlignment: TextInput.AlignVCenter
        clip: true
        echoMode: field.secret ? TextInput.Password : TextInput.Normal
        passwordCharacter: "•"
        color: Theme.text
        selectionColor: Theme.accent
        selectedTextColor: Theme.accentText
        cursorDelegate: Rectangle {
            id: caret
            width: 2
            color: Theme.accent
            visible: input.cursorVisible

            // a cursor of our own does not blink by itself; it stays lit while it moves
            SequentialAnimation {
                id: blink
                running: input.cursorVisible
                loops: Animation.Infinite
                PropertyAction { target: caret; property: "opacity"; value: 1 }
                PauseAnimation { duration: 530 }
                PropertyAction { target: caret; property: "opacity"; value: 0 }
                PauseAnimation { duration: 530 }
            }
            Connections {
                target: input
                function onCursorPositionChanged() {
                    if (blink.running)
                        blink.restart();
                }
            }
        }
        font.family: Theme.fontMono
        font.pixelSize: Theme.u(17)
        onAccepted: field.accepted()

        Text {
            visible: input.text === "" && field.placeholder !== ""
            anchors.verticalCenter: parent.verticalCenter
            leftPadding: Theme.u(6)
            textFormat: Text.PlainText
            text: field.placeholder
            color: Theme.muted
            font: input.font
        }
    }

    // the whole box takes the click, not only the line of text
    HoverHandler {
        cursorShape: Qt.IBeamCursor
    }
    TapHandler {
        onTapped: input.forceActiveFocus()
    }

    function forceActive() {
        input.forceActiveFocus();
    }
}
