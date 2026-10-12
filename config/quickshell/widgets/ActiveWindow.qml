import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import Quickshell.Io
import qs

Widget {
    id: root

    property string windowClass: ""
    property string title: ""

    readonly property string iconPath: {
        if (windowClass === "")
            return "";
        const entry = DesktopEntries.heuristicLookup(windowClass);
        return Quickshell.iconPath(entry?.icon ?? windowClass, true);
    }

    visible: title !== ""
    accent: Colors.green0

    IconImage {
        anchors.verticalCenter: parent.verticalCenter
        visible: root.iconPath !== ""
        implicitSize: 16
        source: root.iconPath
    }

    BarText {
        // Truncate titles over 60 chars
        label: {
            const chars = Array.from(root.title);
            return chars.length > 60 ? chars.slice(0, 60).join("") + "..." : root.title;
        }
    }

    // Initial active window
    Process {
        running: true
        command: ["hyprctl", "-j", "activewindow"]
        stdout: StdioCollector {
            onStreamFinished: {
                const window = JSON.parse(text);
                root.windowClass = window.class ?? "";
                root.title = window.title ?? "";
            }
        }
    }

    Connections {
        target: Hyprland

        function onRawEvent(event) {
            if (event.name === "activewindow") {
                const [windowClass, title] = event.parse(2);
                root.windowClass = windowClass;
                root.title = title;
            }
        }
    }
}
