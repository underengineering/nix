import QtQuick
import Quickshell
import qs

Widget {
    borderWidth: 0

    BarText {
        label: `\u{f0150} ${Qt.formatDateTime(clock.date, "HH:mm")}`
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}
