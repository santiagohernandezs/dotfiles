import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import qs.utils as Utils
import qs.services

Item {
    id: root
    implicitHeight: 200 + 20
    implicitWidth: 300

    anchors {
        top: parent.top
        topMargin: theme.barHeight + 5
        horizontalCenter: parent.horizontalCenter
    }

    Loader {
        active: Utils.States.showCalendar
        anchors.fill: parent

        sourceComponent: Rectangle {
            anchors.fill: parent
            color: theme.bg
            border.width: 2
            border.color: theme.border

            ColumnLayout {
                anchors.fill: parent
                spacing: 0
                anchors.margins: 10

                Text {
                    text: Qt.formatDateTime(Time.date, "MMMM yyyy")
                    font.bold: true
                    color: theme.fg
                }

                DayOfWeekRow {
                    locale: monthGrid.locale
                    Layout.fillWidth: true

                    delegate: Text {
                        text: model.narrowName
                        color: theme.fg
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                }

                MonthGrid {
                    id: monthGrid
                    month: parseInt(Qt.formatDateTime(Time.date, "M")) - 1
                    year: parseInt(Qt.formatDateTime(Time.date, "yyyy"))
                    locale: Qt.locale("en_US")

                    Layout.fillWidth: true

                    delegate: Text {
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        opacity: model.month === monthGrid.month ? 1 : 0.4
                        text: model.day
                        color: model.today ? theme.accent : theme.fg
                        font.bold: model.today
                    }
                }

                Rectangle {
                    implicitHeight: 1
                    opacity: .4
                    implicitWidth: parent.implicitWidth
                }
            }
        }
    }
}
