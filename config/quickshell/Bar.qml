import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.widgets

PanelWindow {
    id: bar

    anchors {
        top: true
        left: true
        right: true
    }
    margins {
        top: Config.margins.top
        left: Config.margins.left
        right: Config.margins.right
    }

    implicitHeight: Config.barHeight
    color: "transparent"
    WlrLayershell.namespace: "crabbar"

    Item {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10

        RowLayout {
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            spacing: 4

            DistroIcon {}
            Workspaces {}
        }

        ActiveWindow {
            anchors.horizontalCenter: parent.horizontalCenter
            height: parent.height
        }

        RowLayout {
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            spacing: 4

            Network {}
            Battery {}
            Cpu {}
            Memory {}
            Sound {}
            KeyboardLayout {}
            Clock {}
        }
    }
}
