import QtQuick
import Quickshell.Io
import qs

Widget {
    id: root

    property real usage: 0

    accent: Colors.orange0

    BarText {
        label: `\u{f035b} ${Math.round(root.usage)}%`
    }

    FileView {
        id: meminfo
        path: "/proc/meminfo"
        onLoaded: {
            const data = text();
            const total = Number(data.match(/^MemTotal:\s+(\d+)/m)?.[1] ?? 0);
            const available = Number(data.match(/^MemAvailable:\s+(\d+)/m)?.[1] ?? 0);
            if (total > 0)
                root.usage = (total - available) / total * 100;
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: meminfo.reload()
    }
}
