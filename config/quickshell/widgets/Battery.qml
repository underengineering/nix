import QtQuick
import Quickshell.Io
import qs

Widget {
    id: root

    readonly property var icons: ["\u{f008e}", "\u{f007a}", "\u{f007b}", "\u{f007c}", "\u{f007d}", "\u{f007e}", "\u{f007f}", "\u{f0080}", "\u{f0081}", "\u{f0082}", "\u{f0079}"]
    readonly property var iconsCharging: ["\u{f089f}", "\u{f089c}", "\u{f0086}", "\u{f0087}", "\u{f0088}", "\u{f089d}", "\u{f0089}", "\u{f089e}", "\u{f008a}", "\u{f008b}", "\u{f0085}"]

    readonly property string basePath: `/sys/class/power_supply/${Config.batteryName}`
    property int capacity: 0
    property string status: ""

    readonly property string icon: {
        const set = status === "Charging" ? iconsCharging : icons;
        const idx = Math.round(Math.min(Math.max(capacity, 0), 100) / 100 * (set.length - 1));
        return set[idx];
    }

    visible: Config.batteryName !== ""
    accent: Colors.blue0

    BarText {
        label: `${root.icon} ${root.capacity}%`
    }

    FileView {
        id: capacityFile
        path: root.visible ? `${root.basePath}/capacity` : ""
        onLoaded: root.capacity = parseInt(text().trim())
    }

    FileView {
        id: statusFile
        path: root.visible ? `${root.basePath}/status` : ""
        onLoaded: root.status = text().trim()
    }

    Timer {
        interval: 1000
        running: root.visible
        repeat: true
        onTriggered: {
            capacityFile.reload();
            statusFile.reload();
        }
    }
}
