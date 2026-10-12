import QtQuick
import Quickshell.Hyprland
import Quickshell.Io
import qs

Widget {
    id: root

    property string layout: ""

    visible: layout !== ""
    accent: Colors.yellow0

    BarText {
        label: Config.layoutMap[root.layout] ?? root.layout
    }

    // Initial layout of the main keyboard
    Process {
        running: true
        command: ["hyprctl", "-j", "devices"]
        stdout: StdioCollector {
            onStreamFinished: {
                const keyboard = JSON.parse(text).keyboards.find(kb => kb.main);
                if (keyboard)
                    root.layout = keyboard.active_keymap;
            }
        }
    }

    Connections {
        target: Hyprland

        function onRawEvent(event) {
            if (event.name === "activelayout")
                root.layout = event.parse(2)[1];
        }
    }
}
