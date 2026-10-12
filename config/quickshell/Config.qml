pragma Singleton

import QtQuick
import Quickshell

// Bar settings
Singleton {
    readonly property var margins: ({ top: 2, left: 0, right: 0, bottom: 0 })
    // Leave empty to hide the distro icon
    readonly property string imagePath: Qt.resolvedUrl("nix-snowflake.svg")
    // Leave empty to hide the battery widget
    readonly property string batteryName: "BAT0"
    readonly property var layoutMap: ({
        "English (US)": "EN",
        "Russian": "RU"
    })

    readonly property int barHeight: 28

    readonly property string fontFamily: "Lexend"
    readonly property string iconFontFamily: "Symbols Nerd Font Mono"
    readonly property int fontSize: 14
    readonly property int fontWeight: Font.Medium
}
