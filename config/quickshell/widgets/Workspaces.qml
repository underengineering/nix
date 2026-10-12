import QtQuick
import Quickshell.Hyprland
import qs

Widget {
    paddingX: 0
    paddingY: 0
    borderWidth: 0

    Repeater {
        // Skip special workspaces (negative ids)
        model: Hyprland.workspaces.values.filter(ws => ws.id > 0)

        Widget {
            id: workspace

            required property HyprlandWorkspace modelData
            readonly property bool active: Hyprland.focusedWorkspace?.id === modelData.id

            height: parent.height
            paddingX: 10
            paddingY: 0
            color: active ? Colors.bg1 : Colors.bg
            accent: Colors.aqua0
            borderWidth: active ? 2 : 0

            BarText {
                label: workspace.modelData.name
            }

            MouseArea {
                parent: workspace
                anchors.fill: parent
                onClicked: workspace.modelData.activate()
            }
        }
    }
}
