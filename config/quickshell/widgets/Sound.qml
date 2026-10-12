import QtQuick
import Quickshell.Services.Pipewire
import qs

Widget {
    id: root

    readonly property PwNode sink: Pipewire.defaultAudioSink
    readonly property bool available: !!(sink?.ready && sink.audio)
    readonly property real volume: available ? sink.audio.volume : 0
    readonly property bool muted: available && sink.audio.muted
    readonly property bool bluetooth: available && sink.name.startsWith("bluez_")

    readonly property string icon: {
        const speakerIcons = ["\u{f057f}", "\u{f0580}", "\u{f057e}"];
        if (bluetooth)
            return muted ? "\u{f00b2}" : "\u{f00b0}";
        if (muted)
            return "\u{f0581}";
        const idx = Math.round(Math.min(volume, 1) * (speakerIcons.length - 1));
        return speakerIcons[idx];
    }

    accent: Colors.green0

    BarText {
        label: root.available ? `${root.icon} ${Math.round(root.volume * 100)}%` : "\u{f075e}"
    }

    PwObjectTracker {
        objects: [root.sink]
    }
}
