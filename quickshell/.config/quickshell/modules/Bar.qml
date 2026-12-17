import QtQuick
import QtQuick.Layouts

import qs.widgets as Widgets
import qs.components as Ui
import qs.utils as Utils

Item {
    id: root
    implicitHeight: theme.barHeight

    anchors {
        top: parent.top
        left: parent.left
        right: parent.right
    }

    Loader {
        active: Utils.States.showBar
        anchors.fill: parent

        sourceComponent: Rectangle {
            anchors.fill: parent
            color: theme.bg
            opacity: 0.8

            GridLayout {
                anchors.fill: parent
                columns: 3
                columnSpacing: 0
                rowSpacing: 0

                Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    RowLayout {
                        anchors.fill: parent
                        spacing: 4

                        Widgets.Workspaces {}

                        Ui.Separator {}

                        Widgets.ActiveWindow {}
                    }
                }

                Item {
                    Layout.preferredWidth: clockWidget.implicitWidth
                    Layout.fillHeight: true

                    Widgets.Time {
                        id: clockWidget
                        anchors.centerIn: parent
                    }
                }

                Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    RowLayout {
                        anchors.fill: parent
                        spacing: 4

                        Item {
                            Layout.fillWidth: true
                        }

                        RowLayout {
                            spacing: 8

                            Widgets.Cpu {}
                            Widgets.Memory {}
                            Widgets.Disk {}
                        }

                        Ui.Separator {}

                        Widgets.Volume {}

                        Ui.Separator {}

                        Widgets.Network {}

                        Ui.Separator {}

                        Widgets.Tray {}

                        Item {
                            width: 2
                        }
                    }
                }
            }
        }
    }
}
