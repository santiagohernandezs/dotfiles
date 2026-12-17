//@ pragma UseQApplication
import Quickshell
import QtQuick
import Quickshell.Io

import qs.modules
import qs.core
import qs.utils as Utils

ShellRoot {
    id: root

    Theme {
        id: theme
    }

    SysInfo {
        id: sys
    }

    IpcHandler {
        target: "barItem"

        function toggleVisibility(): void {
            Utils.States.toggleBar();
        }
    }

    Variants {
        model: Quickshell.screens
        PanelWindow {
            id: panelWin

            property var modelData
            screen: modelData
            visible: Utils.States.showBar || Utils.States.showCalendar || Utils.States.showNetControlPanel
            color: "transparent"
            // Fixed height: resizing the layer surface on every toggle caused flicker.
            // The mask below keeps everything outside the visible items click-through.
            implicitHeight: theme.barHeight + 5 + Math.max(calendarItem.implicitHeight, netControlPanelItem.implicitHeight)
            exclusiveZone: Utils.States.showBar ? theme.barHeight : 0
            mask: Region {
                Region {
                    item: Utils.States.showBar ? barItem : null
                }
                Region {
                    item: Utils.States.showCalendar ? calendarItem : null
                }
                Region {
                    item: Utils.States.showNetControlPanel ? netControlPanelItem : null
                }
            }

            margins {
                top: Utils.States.floatingBar ? 5 : 0
                left: Utils.States.floatingBar ? 5 : 0
                right: Utils.States.floatingBar ? 5 : 0
            }

            anchors {
                top: true
                left: true
                right: true
            }

            Bar {
                id: barItem
            }

            Calendar {
                id: calendarItem
            }

            NetControlPanel {
                id: netControlPanelItem
            }
        }
    }
}
