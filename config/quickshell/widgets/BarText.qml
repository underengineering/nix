import QtQuick
import qs

// Label that renders Nerd Font icons (private use area glyphs, incl. the
// supplementary planes as surrogate pairs) with the icon font
Text {
    property string label

    anchors.verticalCenter: parent?.verticalCenter
    color: Colors.fg
    font.family: Config.fontFamily
    font.pixelSize: Config.fontSize
    font.weight: Config.fontWeight
    textFormat: Text.RichText
    text: label
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/[\ue000-\uf8ff]|[\udb80-\udbbf][\udc00-\udfff]/g, `<font face="${Config.iconFontFamily}">$&</font>`)
}
