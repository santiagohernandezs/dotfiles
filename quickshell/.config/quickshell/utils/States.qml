pragma Singleton
import Quickshell
import QtQuick

Singleton {
    id: root

    property bool showBar: true
    property bool floatingBar: true
    property bool showCalendar: false
    property bool showNetControlPanel: false

    property bool enableBar: true

    function toggleBar(): void {
        root.showBar = !root.showBar;
    }

    function toggleCalendar(): void {
        root.showCalendar = !root.showCalendar;
    }

    function toggleFloating(): void {
        root.floatingBar = !root.floatingBar;
    }

    function toggleNetControlPanel(): void {
        root.showNetControlPanel = !root.showNetControlPanel;
    }
}
