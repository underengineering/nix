import QtQuick
import Quickshell.Io
import qs

Widget {
    id: root

    property real usage: 0
    property real lastTotal: 0
    property real lastIdle: 0

    accent: Colors.red0

    BarText {
        label: `\u{f2db} ${Math.round(root.usage)}%`
    }

    FileView {
        id: stat
        path: "/proc/stat"
        onLoaded: {
            const match = text().match(/^cpu\s+(.*)$/m);
            if (!match)
                return;

            const fields = match[1].trim().split(/\s+/).map(Number);
            // user nice system idle iowait irq softirq steal
            const total = fields.slice(0, 8).reduce((a, b) => a + b, 0);
            const idle = fields[3] + fields[4];

            const totalDiff = total - root.lastTotal;
            if (root.lastTotal > 0 && totalDiff > 0)
                root.usage = (1 - (idle - root.lastIdle) / totalDiff) * 100;

            root.lastTotal = total;
            root.lastIdle = idle;
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: stat.reload()
    }
}
