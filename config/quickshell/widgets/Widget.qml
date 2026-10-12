import QtQuick
import QtQuick.Layouts
import qs

// Rounded pill with an optional colored bottom border (the `.widget` class)
Rectangle {
    id: root

    property color accent: "transparent"
    property int borderWidth: 2
    property int paddingX: 7
    property int paddingY: 4
    property alias spacing: row.spacing
    default property alias content: row.data

    implicitWidth: row.implicitWidth + paddingX * 2
    implicitHeight: row.implicitHeight + paddingY * 2 + borderWidth
    Layout.fillHeight: true
    radius: 8
    color: Colors.bg0

    // Bottom border that follows the rounded corners, like GTK's border-bottom
    Item {
        visible: root.borderWidth > 0
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: root.radius
        clip: true

        Rectangle {
            anchors.bottom: parent.bottom
            width: root.width
            height: root.height
            radius: root.radius
            color: root.accent
        }

        Rectangle {
            anchors.bottom: parent.bottom
            anchors.bottomMargin: root.borderWidth
            width: root.width
            height: root.height
            radius: root.radius
            color: root.color
        }
    }

    Row {
        id: row
        x: root.paddingX
        y: root.paddingY
        height: root.height - root.paddingY * 2 - root.borderWidth
        spacing: 4
    }
}
