import QtQuick
import qs

Widget {
    visible: Config.imagePath !== ""
    borderWidth: 0

    Image {
        anchors.verticalCenter: parent.verticalCenter
        width: 16
        height: 16
        sourceSize: Qt.size(16, 16)
        source: Config.imagePath !== "" ? Config.imagePath : ""
    }
}
