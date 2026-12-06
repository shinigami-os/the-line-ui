import QtQuick
import QtTest
import TheLine.Ui

// Every part of the kit is made at the two scales an app uses (1: the shell, 2: the installer on a big canvas), and the
// rules that keep the kit and its apps in step are checked.
TestCase {
    id: tc
    name: "Kit"
    width: 800
    height: 600
    when: windowShown

    Item {
        id: stage
        width: 800
        height: 600
    }

    readonly property var types: ["CenterDialog", "Choice", "Field", "HoldButton", "Icon", "KeyCap", "KindBadge", "LineSlider",
        "ListRow", "PanelItem", "Reading", "SearchField", "Sentence", "Tile", "Toggle"]

    function cleanup() {
        Theme.scale = 1;
    }

    function test_every_type_is_made_at_both_scales_data() {
        const rows = [];
        for (const scale of [1, 2]) {
            for (const type of types)
                rows.push({ tag: type + " at scale " + scale, type: type, scale: scale });
        }
        return rows;
    }

    function test_every_type_is_made_at_both_scales(data) {
        Theme.scale = data.scale;
        const object = Qt.createQmlObject("import QtQuick\nimport TheLine.Ui\n" + data.type + " {}", stage, data.type);
        verify(object !== null, data.type + " was not made");
        verify(isFinite(object.width) && isFinite(object.height), data.type + " has a size");
        object.destroy();
    }

    function test_u_keeps_zero_and_whole_pixels() {
        Theme.scale = 1;
        compare(Theme.u(0), 0);
        compare(Theme.u(10), 10);
        verify(Theme.u(-5) <= -1);
        Theme.scale = 2;
        compare(Theme.u(10), 20);
        compare(Theme.u(0), 0);
        verify(Theme.u(0.2) >= 1);   // never less than a pixel
    }

    function test_motion_has_its_holds_unscaled() {
        Anim.reduce = true;
        compare(Anim.d(700), 1);
        compare(Anim.gaugeHold, 1400);
        Anim.reduce = false;
        Anim.scale = 0.5;
        compare(Anim.d(700), 350);
        Anim.scale = 1;
    }

    function test_hold_button_continues_from_where_it_is() {
        const button = Qt.createQmlObject("import QtQuick\nimport TheLine.Ui\nHoldButton { label: 'x'; holdMs: 1000 }", stage, "hold");
        button.held = 0.5;   // draining back, half way
        button.press();
        wait(120);
        verify(button.held >= 0.5, "it restarted from empty: " + button.held);
        button.release();
        button.destroy();
    }

    // The version the kit says it is (Version.text) is the one its qmldir gives the module: raised together, always.
    function test_version_matches_qmldir() {
        const request = new XMLHttpRequest();
        request.open("GET", Qt.resolvedUrl("../TheLine/Ui/qmldir"), false);
        request.send();
        const line = request.responseText.split("\n").find(l => l.startsWith("singleton Version "));
        verify(line !== undefined, "qmldir has no Version line");
        compare(line.split(/\s+/)[2], Version.text);
    }
}
