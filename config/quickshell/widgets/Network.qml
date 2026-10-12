import QtQuick
import Quickshell.Io
import qs

Widget {
    id: root

    // Bytes transferred during the last second
    property real received: 0
    property real transmitted: 0
    property real lastRx: -1
    property real lastTx: -1
    // Interface that routes to the global internet, empty when offline
    property string iface: ""

    onIfaceChanged: {
        lastRx = -1;
        lastTx = -1;
        received = 0;
        transmitted = 0;
    }

    function formatSize(size) {
        if (size < 1024)
            return `${size}B`;
        if (size < 1024 * 1024)
            return `${(size / 1024).toFixed(1)}KB`;
        return `${(size / 1024 / 1024).toFixed(1)}MB`;
    }

    accent: Colors.purple0

    BarText {
        label: `\u{f0552} ${root.formatSize(root.transmitted)}\u{e621}\u{f01da} ${root.formatSize(root.received)}`
    }

    FileView {
        id: rxFile
        path: root.iface !== "" ? `/sys/class/net/${root.iface}/statistics/rx_bytes` : ""
        onLoaded: {
            const value = Number(text().trim());
            if (root.lastRx >= 0)
                root.received = Math.max(0, value - root.lastRx);
            root.lastRx = value;
        }
    }

    FileView {
        id: txFile
        path: root.iface !== "" ? `/sys/class/net/${root.iface}/statistics/tx_bytes` : ""
        onLoaded: {
            const value = Number(text().trim());
            if (root.lastTx >= 0)
                root.transmitted = Math.max(0, value - root.lastTx);
            root.lastTx = value;
        }
    }

    Process {
        id: routeProc
        command: ["ip", "-o", "route", "get", "1.1.1.1"]
        stdout: StdioCollector {
            onStreamFinished: root.iface = text.match(/\bdev (\S+)/)?.[1] ?? ""
        }
    }

    Timer {
        interval: 5000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: routeProc.running = true
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: {
            if (root.iface === "")
                return;
            rxFile.reload();
            txFile.reload();
        }
    }
}
